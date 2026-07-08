import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/notification.dart';

class NotificationService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final String _collection = 'notifications';

  /// Créer une notification
  Future<void> createNotification(
    NotificationModel notification,
  ) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(notification.id)
          .set(notification.toMap());
    } catch (e) {
      throw Exception(
        'Erreur lors de la création de la notification : $e',
      );
    }
  }

  /// Notifications d'une église
  Future<List<NotificationModel>> getChurchNotifications(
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
            (doc) => NotificationModel.fromMap(doc.data()),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des notifications : $e',
      );
    }
  }

  /// Notifications pour un utilisateur
  Future<List<NotificationModel>> getUserNotifications(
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
            (doc) => NotificationModel.fromMap(doc.data()),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des notifications utilisateur : $e',
      );
    }
  }

  /// Notifications non lues
  Future<List<NotificationModel>> getUnreadNotifications(
    String userId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('userId', isEqualTo: userId)
          .where('isRead', isEqualTo: false)
          .get();

      return snapshot.docs
          .map(
            (doc) => NotificationModel.fromMap(doc.data()),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des notifications non lues : $e',
      );
    }
  }

  /// Marquer comme lu
  Future<void> markAsRead(String notificationId) async {
    try {
      await _firestore.collection(_collection).doc(notificationId).update({
        'isRead': true,
      });
    } catch (e) {
      throw Exception(
        'Erreur lors du marquage de la notification : $e',
      );
    }
  }

  /// Flux temps réel
  Stream<List<NotificationModel>> streamNotifications(String userId) {
    return _firestore
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => NotificationModel.fromMap(doc.data()),
              )
              .toList(),
        );
  }
}
