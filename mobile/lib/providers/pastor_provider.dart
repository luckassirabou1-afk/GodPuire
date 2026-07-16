import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/donation_stats_model.dart';
import '../models/user_model.dart';
import '../models/withdrawal_model.dart';
import '../services/api_client.dart';
import 'auth_provider.dart';

/// Évolution des dons de l'église (ex: total par mois, sur les 6-12
/// derniers mois) pour le graphique du tableau de bord pasteur.
final donationStatsProvider =
    FutureProvider<List<DonationStatsPoint>>((ref) async {
  final api = ref.read(apiClientProvider);
  final churchId = ref.watch(authProvider).user?.churchId;
  final data =
      await api.get('/pastor/donation-stats', query: {'church_id': churchId})
          as List<dynamic>;
  return data
      .map((j) => DonationStatsPoint.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Demandes de retrait en attente de validation par le pasteur.
final pendingWithdrawalsProvider =
    FutureProvider<List<WithdrawalModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final churchId = ref.watch(authProvider).user?.churchId;
  final data = await api.get('/withdrawals', query: {
    'church_id': churchId,
    'status': 'pending',
  }) as List<dynamic>;
  return data
      .map((j) => WithdrawalModel.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Approuve ou rejette une demande de retrait du trésorier.
class WithdrawalDecisionNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  WithdrawalDecisionNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<bool> decide(
      {required String withdrawalId, required bool approve}) async {
    state = const AsyncValue.loading();
    try {
      final api = _ref.read(apiClientProvider);
      final action = approve ? 'approve' : 'reject';
      await api.patch('/withdrawals/$withdrawalId/$action');
      state = const AsyncValue.data(null);
      _ref.invalidate(pendingWithdrawalsProvider);
      return true;
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}

final withdrawalDecisionProvider =
    StateNotifierProvider<WithdrawalDecisionNotifier, AsyncValue<void>>((ref) {
  return WithdrawalDecisionNotifier(ref);
});

/// Génère un code d'invitation à usage unique pour un trésorier ou un diacre.
class InvitationNotifier extends StateNotifier<AsyncValue<String?>> {
  final Ref _ref;

  InvitationNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<String?> generate({required UserRole role}) async {
    state = const AsyncValue.loading();
    try {
      final api = _ref.read(apiClientProvider);
      final data = await api.post('/invitations', data: {'role': role.value})
          as Map<String, dynamic>;
      final code = data['code'] as String;
      state = AsyncValue.data(code);
      return code;
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }
}

final invitationProvider =
    StateNotifierProvider<InvitationNotifier, AsyncValue<String?>>((ref) {
  return InvitationNotifier(ref);
});
