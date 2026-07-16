import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction_model.dart';
import 'auth_provider.dart';

/// Détail technique de la transaction LigdiCash liée à un don donné
/// (commission appliquée, référence de paiement...). Utile pour le
/// trésorier ou le pasteur qui veulent comprendre le montant net crédité
/// à l'église après commission — le fidèle, lui, n'a besoin que du
/// DonationModel (montant brut + statut), déjà géré par donation_provider.dart.
final transactionForDonationProvider =
    FutureProvider.family<TransactionModel, String>((ref, donationId) async {
  final api = ref.read(apiClientProvider);
  final data = await api.get('/donations/$donationId/transaction')
      as Map<String, dynamic>;
  return TransactionModel.fromJson(data);
});
