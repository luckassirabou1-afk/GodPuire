import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/notification.dart';

/// Couche d'accès aux données des notifications (collection `notifications`).
class NotificationRepository {
  NotificationRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collection = 'notifications';

  CollectionReference<Map<String, dynamic>> get _notifications =>
      _firestore.collection(_collection);

  /// Crée une notification.
  Future<void> createNotification(NotificationModel notification) async {
    try {
      await _notifications.doc(notification.id).set(notification.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la création de la notification : $e');
    }
  }

  /// Notifications d'une église.
  Future<List<NotificationModel>> getChurchNotifications(
    String churchId,
  ) async {
    try {
      final snapshot = await _notifications
          .where('churchId', isEqualTo: churchId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => NotificationModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des notifications : $e');
    }
  }

  /// Notifications destinées à un utilisateur.
  Future<List<NotificationModel>> getUserNotifications(
    String receiverId,
  ) async {
    try {
      final snapshot = await _notifications
          .where('receiverId', isEqualTo: receiverId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => NotificationModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des notifications utilisateur : $e',
      );
    }
  }

  /// Notifications non lues d'un utilisateur.
  Future<List<NotificationModel>> getUnreadNotifications(
    String receiverId,
  ) async {
    try {
      final snapshot = await _notifications
          .where('receiverId', isEqualTo: receiverId)
          .where('isRead', isEqualTo: false)
          .get();

      return snapshot.docs
          .map((doc) => NotificationModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des notifications non lues : $e',
      );
    }
  }

  /// Marque une notification comme lue.
  Future<void> markAsRead(String notificationId) async {
    try {
      await _notifications.doc(notificationId).update({'isRead': true});
    } catch (e) {
      throw Exception('Erreur lors du marquage de la notification : $e');
    }
  }

  /// Marque toutes les notifications d'un utilisateur comme lues.
  Future<void> markAllAsRead(String receiverId) async {
    try {
      final unread = await getUnreadNotifications(receiverId);

      final batch = _firestore.batch();
      for (final notification in unread) {
        batch.update(
          _notifications.doc(notification.id),
          {'isRead': true},
        );
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Erreur lors du marquage des notifications : $e');
    }
  }

  /// Supprime une notification.
  Future<void> deleteNotification(String notificationId) async {
    try {
      await _notifications.doc(notificationId).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression de la notification : $e');
    }
  }

  /// Nombre de notifications non lues d'un utilisateur.
  Future<int> getUnreadCount(String receiverId) async {
    try {
      final unread = await getUnreadNotifications(receiverId);

      return unread.length;
    } catch (e) {
      throw Exception('Erreur lors du comptage des notifications : $e');
    }
  }

  /// Flux temps réel des notifications d'un utilisateur.
  Stream<List<NotificationModel>> streamNotifications(String receiverId) {
    return _notifications
        .where('receiverId', isEqualTo: receiverId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => NotificationModel.fromMap(doc.data()))
              .toList(),
        );
  }
}
