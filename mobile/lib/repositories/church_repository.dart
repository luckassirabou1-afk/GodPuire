import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/church.dart';

/// Couche d'accès aux données des églises (collection `churches`).
class ChurchRepository {
  ChurchRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collection = 'churches';

  CollectionReference<Map<String, dynamic>> get _churches =>
      _firestore.collection(_collection);

  /// Ajoute (ou remplace) une église.
  Future<void> addChurch(Church church) async {
    try {
      await _churches.doc(church.id).set(church.toMap());
    } catch (e) {
      throw Exception('Erreur lors de l\'enregistrement de l\'église : $e');
    }
  }

  /// Récupère une église par son identifiant.
  Future<Church?> getChurchById(String churchId) async {
    try {
      final doc = await _churches.doc(churchId).get();

      if (!doc.exists) return null;

      return Church.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Erreur lors du chargement de l\'église : $e');
    }
  }

  /// Récupère toutes les églises.
  Future<List<Church>> getAllChurches() async {
    try {
      final snapshot = await _churches.orderBy('name').get();

      return snapshot.docs.map((doc) => Church.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des églises : $e');
    }
  }

  /// Récupère uniquement les églises actives.
  Future<List<Church>> getActiveChurches() async {
    try {
      final snapshot =
          await _churches.where('isActive', isEqualTo: true).get();

      return snapshot.docs.map((doc) => Church.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des églises actives : $e');
    }
  }

  /// Récupère les églises d'un pays.
  Future<List<Church>> getChurchesByCountry(String country) async {
    try {
      final snapshot =
          await _churches.where('country', isEqualTo: country).get();

      return snapshot.docs.map((doc) => Church.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des églises du pays : $e');
    }
  }

  /// Récupère l'église gérée par un pasteur donné.
  Future<Church?> getChurchByPastor(String pastorId) async {
    try {
      final snapshot = await _churches
          .where('pastorId', isEqualTo: pastorId)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) return null;

      return Church.fromMap(snapshot.docs.first.data());
    } catch (e) {
      throw Exception('Erreur lors du chargement de l\'église du pasteur : $e');
    }
  }

  /// Met à jour une église.
  Future<void> updateChurch(Church church) async {
    try {
      await _churches.doc(church.id).update(church.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour de l\'église : $e');
    }
  }

  /// Désactive une église.
  Future<void> deactivateChurch(String churchId) async {
    try {
      await _churches.doc(churchId).update({'isActive': false});
    } catch (e) {
      throw Exception('Erreur lors de la désactivation de l\'église : $e');
    }
  }

  /// Réactive une église.
  Future<void> activateChurch(String churchId) async {
    try {
      await _churches.doc(churchId).update({'isActive': true});
    } catch (e) {
      throw Exception('Erreur lors de la réactivation de l\'église : $e');
    }
  }

  /// Supprime définitivement une église.
  Future<void> deleteChurch(String churchId) async {
    try {
      await _churches.doc(churchId).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression de l\'église : $e');
    }
  }

  /// Flux temps réel de toutes les églises.
  Stream<List<Church>> streamChurches() {
    return _churches.orderBy('name').snapshots().map(
          (snapshot) =>
              snapshot.docs.map((doc) => Church.fromMap(doc.data())).toList(),
        );
  }

  /// Nombre total d'églises.
  Future<int> getChurchCount() async {
    try {
      final snapshot = await _churches.get();

      return snapshot.docs.length;
    } catch (e) {
      throw Exception('Erreur lors du comptage des églises : $e');
    }
  }
}
