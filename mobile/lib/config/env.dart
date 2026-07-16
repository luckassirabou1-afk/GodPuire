import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;

/// Configuration d'environnement de l'application.
///
/// En production, passe la valeur via --dart-define au moment du build :
/// flutter run --dart-define=API_BASE_URL=https://api.godpuire.com/api/v1
class Env {
  Env._();

  static const String _override =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');

  /// L'URL varie selon la plateforme d'exécution :
  /// - Web (Chrome) et Desktop -> localhost fonctionne directement.
  /// - Émulateur Android -> 10.0.2.2 est l'alias vers le "localhost" de la machine hôte.
  /// - Simulateur iOS -> localhost fonctionne aussi.
  /// - Téléphone physique -> remplace par l'IP locale de ton PC (ex: 192.168.x.x).
  static String get apiBaseUrl {
    if (_override.isNotEmpty) return _override;

    if (kIsWeb) return 'http://localhost:3000/api/v1';
    if (defaultTargetPlatform == TargetPlatform.android)
      return 'http://10.0.2.2:3000/api/v1';
    return 'http://localhost:3000/api/v1';
  }
}
