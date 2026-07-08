import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/announcement.dart';

/// Couche d'accès aux données des annonces (collection `announcements`).
class AnnouncementRepository {
  AnnouncementRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collection = 'announcements';

  CollectionReference<Map<String, dynamic>> get _announcements =>
      _firestore.collection(_collection);

  /// Crée (ou remplace) une annonce.
  Future<void> addAnnouncement(Announcement announcement) async {
    try {
      await _announcements.doc(announcement.id).set(announcement.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la création de l\'annonce : $e');
    }
  }

  /// Récupère une annonce par son identifiant.
  Future<Announcement?> getAnnouncementById(String announcementId) async {
    try {
      final doc = await _announcements.doc(announcementId).get();

      if (!doc.exists) return null;

      return Announcement.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Erreur lors du chargement de l\'annonce : $e');
    }
  }

  /// Toutes les annonces d'une église.
  Future<List<Announcement>> getChurchAnnouncements(String churchId) async {
    try {
      final snapshot = await _announcements
          .where('churchId', isEqualTo: churchId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => Announcement.fromMap(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des annonces : $e');
    }
  }

  /// Annonces actives d'une église.
  Future<List<Announcement>> getActiveAnnouncements(String churchId) async {
    try {
      final snapshot = await _announcements
          .where('churchId', isEqualTo: churchId)
          .where('isActive', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => Announcement.fromMap(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des annonces actives : $e');
    }
  }

  /// Met à jour une annonce.
  Future<void> updateAnnouncement(Announcement announcement) async {
    try {
      await _announcements.doc(announcement.id).update(announcement.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour de l\'annonce : $e');
    }
  }

  /// Désactive une annonce.
  Future<void> deactivateAnnouncement(String announcementId) async {
    try {
      await _announcements.doc(announcementId).update({'isActive': false});
    } catch (e) {
      throw Exception('Erreur lors de la désactivation de l\'annonce : $e');
    }
  }

  /// Supprime définitivement une annonce.
  Future<void> deleteAnnouncement(String announcementId) async {
    try {
      await _announcements.doc(announcementId).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression de l\'annonce : $e');
    }
  }

  /// Flux temps réel des annonces d'une église.
  Stream<List<Announcement>> streamChurchAnnouncements(String churchId) {
    return _announcements
        .where('churchId', isEqualTo: churchId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Announcement.fromMap(doc.data()))
              .toList(),
        );
  }
}
