import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/report_model.dart';
import '../../providers/donation_provider.dart';
import '../../services/api_client.dart';
import '../../theme/app_colors.dart';
import '../../widgets/report_period_selector.dart';

class ReportsExportScreen extends ConsumerStatefulWidget {
  const ReportsExportScreen({super.key});

  @override
  ConsumerState<ReportsExportScreen> createState() =>
      _ReportsExportScreenState();
}

class _ReportsExportScreenState extends ConsumerState<ReportsExportScreen> {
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
      appBar: AppBar(title: const Text('Exporter un rapport')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
