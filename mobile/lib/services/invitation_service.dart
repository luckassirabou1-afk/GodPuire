import 'api_client.dart';

/// Centralise les appels API liés aux codes d'invitation (génération par
/// le pasteur, utilisation par le trésorier/diacre à l'inscription).
///
/// Note : pastor_provider.dart (génération) et auth_provider.dart
/// (utilisation à l'inscription) appellent aujourd'hui directement
/// ApiClient pour ces deux actions — ce service fait exactement la même
/// chose, regroupé au même endroit, si tu préfères centraliser cette
/// logique plutôt que de la laisser dans les providers.
class InvitationService {
  final ApiClient _api;

  InvitationService(this._api);

  /// Génère un code d'invitation à usage unique pour un rôle donné
  /// (trésorier ou diacre), scopé à l'église du pasteur connecté.
  /// Retourne le code généré (ex: "GDP-4F7K2A").
  Future<String> generate({required String role}) async {
    final data = await _api.post('/invitations', data: {'role': role})
        as Map<String, dynamic>;
    return data['code'] as String;
  }

  /// Utilise un code d'invitation pour finaliser l'inscription d'un
  /// trésorier ou d'un diacre (après création du compte Firebase).
  /// Retourne le profil utilisateur créé (rôle, église...).
  Future<Map<String, dynamic>> redeem({
    required String code,
    required String fullName,
    required String phone,
  }) async {
    final data = await _api.post('/invitations/$code/redeem', data: {
      'full_name': fullName,
      'phone': phone,
    }) as Map<String, dynamic>;
    return data;
  }
}
