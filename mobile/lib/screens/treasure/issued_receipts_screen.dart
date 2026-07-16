import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/donation_model.dart';
import '../../providers/treasurer_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/donation_card.dart';
import '../donor/receipt_detail_screen.dart';

/// Contrairement à church_donations_screen.dart (tous les dons, quel que
/// soit leur statut), cet écran ne montre que les dons confirmés pour
/// lesquels un reçu a été délivré — pratique pour le trésorier qui doit
/// retrouver rapidement un reçu précis.
class IssuedReceiptsScreen extends ConsumerWidget {
  const IssuedReceiptsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final donationsAsync = ref.watch(churchDonationsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Reçus délivrés')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(churchDonationsProvider.future),
        child: donationsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => ListView(
            children: const [
              SizedBox(height: 120),
              Center(
                child: Text('Impossible de charger les reçus.',
                    style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
          data: (donations) {
            final withReceipt = donations
                .where((d) =>
                    d.status == DonationStatus.completed && d.receiptId != null)
                .toList();

            if (withReceipt.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Text('Aucun reçu délivré pour le moment.',
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ],
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: withReceipt.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final donation = withReceipt[index];
                return DonationCard(
                  donation: donation,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) =>
                            ReceiptDetailScreen(donation: donation)),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
