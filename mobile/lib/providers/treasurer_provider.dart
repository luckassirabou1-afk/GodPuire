import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/donation_model.dart';
import '../models/report_model.dart';
import '../models/withdrawal_model.dart';
import '../services/api_client.dart';
import 'auth_provider.dart';

/// Résumé financier de l'église (solde, total du mois, retraits en attente).
final treasurerSummaryProvider =
    FutureProvider<TreasurerSummaryModel>((ref) async {
  final api = ref.read(apiClientProvider);
  final churchId = ref.watch(authProvider).user?.churchId;
  final data =
      await api.get('/treasurer/summary', query: {'church_id': churchId})
          as Map<String, dynamic>;
  return TreasurerSummaryModel.fromJson(data);
});

/// Tous les dons reçus par l'église (contrairement à donationHistoryProvider
/// qui ne montre que les dons du fidèle connecté).
final churchDonationsProvider =
    FutureProvider<List<DonationModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final churchId = ref.watch(authProvider).user?.churchId;
  final data = await api.get('/donations', query: {'church_id': churchId})
      as List<dynamic>;
  return data
      .map((j) => DonationModel.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Historique des demandes de retrait de l'église.
final withdrawalHistoryProvider =
    FutureProvider<List<WithdrawalModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final churchId = ref.watch(authProvider).user?.churchId;
  final data = await api.get('/withdrawals', query: {'church_id': churchId})
      as List<dynamic>;
  return data
      .map((j) => WithdrawalModel.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Gère la soumission d'une nouvelle demande de retrait.
class WithdrawalSubmissionNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  WithdrawalSubmissionNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<bool> submit({required double amount, String? reason}) async {
    state = const AsyncValue.loading();
    try {
      final api = _ref.read(apiClientProvider);
      await api.post('/withdrawals', data: {
        'amount': amount,
        if (reason != null && reason.isNotEmpty) 'reason': reason,
      });
      state = const AsyncValue.data(null);
      _ref.invalidate(withdrawalHistoryProvider);
      _ref.invalidate(treasurerSummaryProvider);
      return true;
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}

final withdrawalSubmissionProvider =
    StateNotifierProvider<WithdrawalSubmissionNotifier, AsyncValue<void>>(
        (ref) {
  return WithdrawalSubmissionNotifier(ref);
});
