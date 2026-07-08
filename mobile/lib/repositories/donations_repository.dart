import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/donation.dart';

/// Couche d'accès aux données des dons (collection `donations`).
class DonationsRepository {
  DonationsRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collection = 'donations';

  CollectionReference<Map<String, dynamic>> get _donations =>
      _firestore.collection(_collection);

  /// Enregistre un don.
  Future<void> addDonation(Donation donation) async {
    try {
      await _donations.doc(donation.id).set(donation.toMap());
    } catch (e) {
      throw Exception('Erreur lors de l\'enregistrement du don : $e');
    }
  }

  /// Récupère un don par son identifiant.
  Future<Donation?> getDonationById(String donationId) async {
    try {
      final doc = await _donations.doc(donationId).get();

      if (!doc.exists) return null;

      return Donation.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Erreur lors du chargement du don : $e');
    }
  }

  /// Historique des dons d'un fidèle.
  Future<List<Donation>> getUserDonations(String userId) async {
    try {
      final snapshot = await _donations
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => Donation.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des dons : $e');
    }
  }

  /// Tous les dons d'une église.
  Future<List<Donation>> getChurchDonations(String churchId) async {
    try {
      final snapshot = await _donations
          .where('churchId', isEqualTo: churchId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => Donation.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des dons de l\'église : $e',
      );
    }
  }

  /// Dons d'une catégorie donnée au sein d'une église.
  Future<List<Donation>> getChurchDonationsByCategory({
    required String churchId,
    required String categoryId,
  }) async {
    try {
      final snapshot = await _donations
          .where('churchId', isEqualTo: churchId)
          .where('categoryId', isEqualTo: categoryId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => Donation.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des dons par catégorie : $e');
    }
  }

  /// Flux temps réel des dons d'une église.
  Stream<List<Donation>> streamChurchDonations(String churchId) {
    return _donations
        .where('churchId', isEqualTo: churchId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Donation.fromMap(doc.data())).toList(),
        );
  }

  /// Somme totale des dons d'une église.
  Future<double> getTotalDonations(String churchId) async {
    try {
      final donations = await getChurchDonations(churchId);

      return donations.fold<double>(0, (total, d) => total + d.amount);
    } catch (e) {
      throw Exception('Erreur lors du calcul du total des dons : $e');
    }
  }

  /// Nombre total de dons d'une église.
  Future<int> getDonationCount(String churchId) async {
    try {
      final snapshot =
          await _donations.where('churchId', isEqualTo: churchId).get();

      return snapshot.docs.length;
    } catch (e) {
      throw Exception('Erreur lors du comptage des dons : $e');
    }
  }

  /// Met à jour le statut d'un don.
  Future<void> updateDonationStatus({
    required String donationId,
    required String status,
  }) async {
    try {
      await _donations.doc(donationId).update({'status': status});
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour du statut du don : $e');
    }
  }
}
