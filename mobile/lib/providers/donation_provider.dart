import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/category_model.dart';
import '../models/donation_model.dart';
import '../services/api_client.dart';
import '../services/file_download_service.dart';
import 'auth_provider.dart';

final fileDownloadServiceProvider = Provider<FileDownloadService>((ref) {
  return FileDownloadService(ref.read(apiClientProvider));
});

/// Catégories de don proposées par l'église du fidèle connecté
/// (dîme, offrande, construction...).
final donationCategoriesProvider =
    FutureProvider<List<DonationCategoryModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final churchId = ref.watch(authProvider).user?.churchId;
  final data =
      await api.get('/donation-categories', query: {'church_id': churchId})
          as List<dynamic>;
  return data
      .map((j) => DonationCategoryModel.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Historique des dons du fidèle connecté, du plus récent au plus ancien.
final donationHistoryProvider =
    FutureProvider<List<DonationModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final data = await api.get('/donations/me') as List<dynamic>;
  return data
      .map((j) => DonationModel.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Résultat renvoyé par le backend après création d'un don : contient
/// éventuellement une URL de paiement à ouvrir (checkout LigdiCash).
class DonationSubmissionResult {
  final DonationModel donation;
  final String? checkoutUrl;

  DonationSubmissionResult({required this.donation, this.checkoutUrl});
}

/// Gère la soumission d'un nouveau don (état de chargement/erreur séparé
/// de l'historique pour ne pas bloquer le reste de l'écran pendant l'appel).
class DonationSubmissionNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  DonationSubmissionNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<DonationSubmissionResult?> submit({
    required double amount,
    required String categoryId,
    required String paymentMethodValue,
  }) async {
    state = const AsyncValue.loading();
    try {
      final api = _ref.read(apiClientProvider);
      final churchId = _ref.read(authProvider).user!.churchId;

      final data = await api.post('/donations', data: {
        'amount': amount,
        'category_id': categoryId,
        'church_id': churchId,
        'payment_method': paymentMethodValue,
      }) as Map<String, dynamic>;

      final donation =
          DonationModel.fromJson(data['donation'] as Map<String, dynamic>);
      final checkoutUrl = data['checkout_url'] as String?;

      state = const AsyncValue.data(null);
      _ref.invalidate(donationHistoryProvider); // rafraîchit l'historique
      return DonationSubmissionResult(
          donation: donation, checkoutUrl: checkoutUrl);
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return null;
    }
  }
}

final donationSubmissionProvider =
    StateNotifierProvider<DonationSubmissionNotifier, AsyncValue<void>>((ref) {
  return DonationSubmissionNotifier(ref);
});
