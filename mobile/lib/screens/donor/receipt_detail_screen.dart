import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/donation_model.dart';
import '../../providers/donation_provider.dart';
import '../../services/api_client.dart';
import '../../theme/app_colors.dart';

class ReceiptDetailScreen extends ConsumerStatefulWidget {
  final DonationModel donation;

  const ReceiptDetailScreen({super.key, required this.donation});

  @override
  ConsumerState<ReceiptDetailScreen> createState() =>
      _ReceiptDetailScreenState();
}

class _ReceiptDetailScreenState extends ConsumerState<ReceiptDetailScreen> {
  bool _downloading = false;

  Future<void> _downloadReceipt() async {
    final receiptId = widget.donation.receiptId;
    if (receiptId == null) return;

    setState(() => _downloading = true);
    try {
      await ref.read(fileDownloadServiceProvider).downloadAndOpen(
            path: '/receipts/$receiptId/download',
            fileName: 'recu_${widget.donation.id}.pdf',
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
    final donation = widget.donation;
    final canDownload = donation.status == DonationStatus.completed &&
        donation.receiptId != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Détail du don')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.brandGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      '${donation.amount.toStringAsFixed(0)} FCFA',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(donation.categoryName,
                        style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _InfoRow(label: 'Statut', value: donation.status.label),
              _InfoRow(
                  label: 'Moyen de paiement',
                  value: donation.paymentMethod.label),
              _InfoRow(
                label: 'Date',
                value:
                    '${donation.createdAt.day.toString().padLeft(2, '0')}/${donation.createdAt.month.toString().padLeft(2, '0')}/${donation.createdAt.year}',
              ),
              _InfoRow(label: 'Référence', value: donation.id),
              const Spacer(),
              if (!canDownload)
                Text(
                  donation.status == DonationStatus.pending
                      ? 'Le reçu sera disponible une fois le paiement confirmé.'
                      : 'Aucun reçu disponible pour ce don.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed:
                    (!canDownload || _downloading) ? null : _downloadReceipt,
                icon: _downloading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Icon(Icons.download),
                label: const Text('Télécharger le reçu (PDF)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
