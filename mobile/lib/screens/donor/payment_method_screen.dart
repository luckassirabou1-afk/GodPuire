import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/category_model.dart';
import '../../models/donation_model.dart';
import '../../providers/donation_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/payment_method_picker.dart';
import 'donation_history_screen.dart';

class PaymentMethodScreen extends ConsumerStatefulWidget {
  final double amount;
  final DonationCategoryModel category;

  const PaymentMethodScreen(
      {super.key, required this.amount, required this.category});

  @override
  ConsumerState<PaymentMethodScreen> createState() =>
      _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends ConsumerState<PaymentMethodScreen> {
  PaymentMethod? _selectedMethod;

  Future<void> _confirm() async {
    if (_selectedMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Choisis un moyen de paiement'),
            backgroundColor: Colors.redAccent),
      );
      return;
    }

    final result = await ref.read(donationSubmissionProvider.notifier).submit(
          amount: widget.amount,
          categoryId: widget.category.id,
          paymentMethodValue: _selectedMethod!.value,
        );

    if (!mounted) return;

    if (result == null) {
      final error = ref.read(donationSubmissionProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(error?.toString() ?? 'Le don a échoué. Réessaie.'),
            backgroundColor: Colors.redAccent),
      );
      return;
    }

    // Ouvre le lien de paiement LigdiCash (Orange Money / Moov Money / Carte).
    if (result.checkoutUrl != null) {
      final uri = Uri.parse(result.checkoutUrl!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }

    if (!mounted) return;
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Don initié 🙏'),
        content: const Text(
          'Finalise le paiement sur ton téléphone. Ton reçu apparaîtra dans ton '
          'historique dès que le paiement sera confirmé.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const DonationHistoryScreen()),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref.watch(donationSubmissionProvider).isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Moyen de paiement')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.brandGreen,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Text(
                      '${widget.amount.toStringAsFixed(0)} FCFA',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.category.name,
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text('Choisis ton moyen de paiement',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 14),
              PaymentMethodPicker(
                selected: _selectedMethod,
                onSelected: (m) => setState(() => _selectedMethod = m),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: isSubmitting ? null : _confirm,
                child: isSubmitting
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.4, color: Colors.white),
                      )
                    : const Text('Confirmer le don'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
