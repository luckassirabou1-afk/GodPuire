import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/report_model.dart';
import '../../providers/donation_provider.dart';
import '../../services/api_client.dart';
import '../../theme/app_colors.dart';
import '../../widgets/report_period_selector.dart';

/// Le pasteur a un accès en lecture aux mêmes rapports que le trésorier
/// (mensuel/trimestriel/annuel, PDF ou Excel) — utile pour vérifier la
/// gestion financière de son église sans passer par le trésorier.
class ChurchReportsScreen extends ConsumerStatefulWidget {
  const ChurchReportsScreen({super.key});

  @override
  ConsumerState<ChurchReportsScreen> createState() =>
      _ChurchReportsScreenState();
}

class _ChurchReportsScreenState extends ConsumerState<ChurchReportsScreen> {
  ReportPeriod _period = ReportPeriod.monthly;
  ReportFormat _format = ReportFormat.pdf;
  bool _downloading = false;

  Future<void> _download() async {
    setState(() => _downloading = true);
    try {
      final extension = _format == ReportFormat.pdf ? 'pdf' : 'xlsx';
      await ref.read(fileDownloadServiceProvider).downloadAndOpen(
        path: '/reports',
        fileName: 'rapport_${_period.value}.$extension',
        query: {'period': _period.value, 'format': _format.value},
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rapport téléchargé ✅')),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.message), backgroundColor: Colors.redAccent));
    } finally {
      if (mounted) setState(() => _downloading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text("Rapports de l'église")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.brandGreen.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Consulte les rapports financiers de ton église, tenus par le trésorier.',
                  style: TextStyle(fontSize: 13, color: AppColors.textPrimary),
                ),
              ),
              const SizedBox(height: 28),
              const Text('Période',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 12),
              ReportPeriodSelector(
                selected: _period,
                onSelected: (p) => setState(() => _period = p),
              ),
              const SizedBox(height: 28),
              const Text('Format',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 12),
              ReportFormatSelector(
                selected: _format,
                onSelected: (f) => setState(() => _format = f),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _downloading ? null : _download,
                icon: _downloading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Icon(Icons.download),
                label: Text(
                    'Télécharger le rapport ${_period.label.toLowerCase()}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
