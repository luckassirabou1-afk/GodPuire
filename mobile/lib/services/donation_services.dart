import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/donation.dart';

class DonationService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final String _collection = 'donations';

  /// Ajouter un don
  Future<void> addDonation(
    Donation donation,
  ) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(donation.id)
          .set(donation.toMap());
    } catch (e) {
      throw Exception(
        'Erreur lors de l\'enregistrement du don : $e',
      );
    }
  }

  /// Obtenir un don par ID
  Future<Donation?> getDonationById(
    String donationId,
  ) async {
    try {
      final doc =
          await _firestore.collection(_collection).doc(donationId).get();

      if (!doc.exists) return null;

      return Donation.fromMap(doc.data()!);
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement du don : $e',
      );
    }
  }

  /// Historique des dons d'un fidèle
  Future<List<Donation>> getUserDonations(
    String userId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map(
            (doc) => Donation.fromMap(doc.data()),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des dons : $e',
      );
    }
  }

  /// Tous les dons d'une église
  Future<List<Donation>> getChurchDonations(
    String churchId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('churchId', isEqualTo: churchId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map(
            (doc) => Donation.fromMap(doc.data()),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des dons de l\'église : $e',
      );
    }
  }

  /// Flux temps réel des dons
  Stream<List<Donation>> streamChurchDonations(
    String churchId,
  ) {
    return _firestore
        .collection(_collection)
        .where('churchId', isEqualTo: churchId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => Donation.fromMap(doc.data()),
              )
              .toList(),
        );
  }

  /// Somme totale des dons d'une église
  Future<double> getTotalDonations(
    String churchId,
  ) async {
    try {
      final donations = await getChurchDonations(churchId);

      double total = 0;

      for (var donation in donations) {
        total += donation.amount;
      }

      return total;
    } catch (e) {
      throw Exception(
        'Erreur lors du calcul du total des dons : $e',
      );
    }
  }

  /// Nombre total de dons
  Future<int> getDonationCount(
    String churchId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('churchId', isEqualTo: churchId)
          .get();

      return snapshot.docs.length;
    } catch (e) {
      throw Exception(
        'Erreur lors du comptage des dons : $e',
      );
    }
  }
}
