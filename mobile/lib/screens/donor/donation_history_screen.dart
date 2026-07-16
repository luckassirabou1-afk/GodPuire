import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/donation_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/donation_card.dart';
import 'receipt_detail_screen.dart';

class DonationHistoryScreen extends ConsumerWidget {
  const DonationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final donationsAsync = ref.watch(donationHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Mes dons')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(donationHistoryProvider.future),
        child: donationsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => ListView(
            children: const [
              SizedBox(height: 120),
              Center(
                child: Text(
                  'Impossible de charger tes dons.',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ],
          ),
          data: (donations) {
            if (donations.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Text(
                      "Tu n'as pas encore fait de don.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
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
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) =>
                              ReceiptDetailScreen(donation: donation)),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
