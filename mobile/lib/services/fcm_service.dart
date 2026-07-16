import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// Gère les notifications push : nouveau don confirmé, retrait à valider
/// (pasteur), décision sur un retrait (trésorier), nouvelle annonce (fidèle).
///
/// Le contenu de la notification est décidé côté backend ; ce service ne
/// fait qu'initialiser Firebase Messaging côté mobile et exposer le flux
/// de messages reçus pendant que l'app est ouverte.
class FcmService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// À appeler une fois au démarrage de l'app (après la connexion de
  /// l'utilisateur, pour pouvoir associer le token à son compte).
  Future<void> initialize() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);

    // Affiche les notifications reçues alors que l'app est au premier plan.
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint(
          'Notification reçue (app ouverte) : ${message.notification?.title}');
      // TODO: brancher un package d'affichage local (ex: flutter_local_notifications)
      // si tu veux un affichage natif même app ouverte.
    });

    // Quand l'utilisateur tape sur une notification qui a ouvert l'app.
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Notification ouverte : ${message.data}');
      // TODO: naviguer vers l'écran pertinent selon message.data['type']
      // (ex: 'donation_confirmed', 'withdrawal_decision', 'new_announcement').
    });
  }

  /// Le token unique de cet appareil, à envoyer au backend
  /// (POST /users/me/fcm-token) pour qu'il sache où notifier cet utilisateur.
  Future<String?> getToken() => _messaging.getToken();

  /// Un fidèle est abonné au "topic" de son église : le backend peut alors
  /// notifier tous les fidèles d'une église en un seul appel (ex: nouvelle
  /// annonce), sans connaître chaque token individuellement.
  Future<void> subscribeToChurchTopic(String churchId) {
    return _messaging.subscribeToTopic('church_$churchId');
  }

  Future<void> unsubscribeFromChurchTopic(String churchId) {
    return _messaging.unsubscribeFromTopic('church_$churchId');
  }
}

/// Handler pour les notifications reçues alors que l'app est fermée ou en
/// arrière-plan. Doit être une fonction top-level (pas une méthode de
/// classe) et enregistrée dans main.dart avant runApp() :
///
/// FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Notification reçue (arrière-plan) : ${message.messageId}');
}
