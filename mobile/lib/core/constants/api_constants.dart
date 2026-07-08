class ApiConstants {
  static const String baseUrl = 'https://api.godpuire.com/api/v1';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';

  // Utilisateurs
  static const String users = '/users';

  // Églises
  static const String churches = '/churches';

  // Membres
  static const String members = '/members';

  // Dons
  static const String donations = '/donations';

  // Paiements
  static const String payments = '/payments';

  // Transactions
  static const String transactions = '/transactions';

  // Rapports
  static const String reports = '/reports';

  // Notifications
  static const String notifications = '/notifications';

  // Annonces
  static const String announcements = '/announcements';

  // Endpoint interne GodPuiré
  static const String ligdiCashPayment = '/payments/ligdicash';

  // ==========================
  // LigdiCash API
  // ==========================

  /// URL de base LigdiCash
  static const String ligdiCashBaseUrl = 'https://app.ligdicash.com/pay/v01';

  /// Créer une facture de paiement
  static const String initiatePaymentEndpoint =
      '/redirect/checkout-invoice/create';

  /// Vérifier une transaction
  static const String verifyPaymentEndpoint = '/transaction';

  /// Clé API LigdiCash
  /// À remplacer plus tard par la clé réelle
  static const String ligdiCashApiKey = 'YOUR_API_KEY';
}
