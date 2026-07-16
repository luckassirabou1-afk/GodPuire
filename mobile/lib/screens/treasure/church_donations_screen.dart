import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/treasurer_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/donation_card.dart';
import '../donor/receipt_detail_screen.dart';

class ChurchDonationsScreen extends ConsumerWidget {
  const ChurchDonationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final donationsAsync = ref.watch(churchDonationsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Dons reçus')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(churchDonationsProvider.future),
        child: donationsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => ListView(
            children: const [
              SizedBox(height: 120),
              Center(
                child: Text('Impossible de charger les dons.',
                    style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
          data: (donations) {
            if (donations.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Text("Aucun don reçu pour l'instant.",
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ],
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: donations.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final donation = donations[index];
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
