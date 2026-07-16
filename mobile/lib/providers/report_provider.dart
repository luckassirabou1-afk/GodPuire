import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/report_model.dart';
import '../services/api_client.dart';
import 'donation_provider.dart'; // fileDownloadServiceProvider

/// Gère le téléchargement d'un rapport financier de l'église (utilisé par
/// treasurer/reports_export_screen.dart ET pastor/church_reports_screen.dart
/// — auparavant dupliqué dans les deux écrans, centralisé ici).
class ReportDownloadNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  ReportDownloadNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<bool> download(
      {required ReportPeriod period, required ReportFormat format}) async {
    state = const AsyncValue.loading();
    try {
      final extension = format == ReportFormat.pdf ? 'pdf' : 'xlsx';
      await _ref.read(fileDownloadServiceProvider).downloadAndOpen(
        path: '/reports',
        fileName: 'rapport_${period.value}.$extension',
        query: {'period': period.value, 'format': format.value},
      );
      state = const AsyncValue.data(null);
      return true;
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}

final reportDownloadProvider =
    StateNotifierProvider<ReportDownloadNotifier, AsyncValue<void>>((ref) {
  return ReportDownloadNotifier(ref);
});
