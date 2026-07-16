import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/treasurer_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/donation_card.dart';
import '../../widgets/withdrawal_status_badge.dart';
import 'church_donations_screen.dart';
import 'reports_export_screen.dart';
import 'withdrawal_history_screen.dart';
import 'withdrawal_request_screen.dart';

class TreasurerDashboardScreen extends ConsumerWidget {
  const TreasurerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    final summaryAsync = ref.watch(treasurerSummaryProvider);
    final donationsAsync = ref.watch(churchDonationsProvider);
    final withdrawalsAsync = ref.watch(withdrawalHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const AppLogo(iconSize: 32, showWordmark: false),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(treasurerSummaryProvider);
          ref.invalidate(churchDonationsProvider);
          ref.invalidate(withdrawalHistoryProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Bonjour ${user?.fullName.split(' ').first ?? ''} 👋',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(user?.churchName ?? '',
                style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 20),

            // Carte solde
            summaryAsync.when(
              loading: () => Container(
                height: 110,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(child: CircularProgressIndicator()),
              ),
              error: (err, _) => const Text('Impossible de charger le solde.',
                  style: TextStyle(color: Colors.redAccent)),
              data: (summary) => Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.brandGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Solde disponible',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Text(
                      '${summary.balance.toStringAsFixed(0)} FCFA',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                            'Ce mois-ci : ${summary.totalThisMonth.toStringAsFixed(0)} FCFA',
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 13)),
                        if (summary.pendingWithdrawals > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${summary.pendingWithdrawals} retrait(s) en attente',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Actions rapides
            Row(
              children: [
                Expanded(
                  child: _QuickAction(
                    icon: Icons.arrow_upward,
                    label: 'Demander\nun retrait',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const WithdrawalRequestScreen())),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.receipt_long,
                    label: 'Dons\nreçus',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const ChurchDonationsScreen())),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.bar_chart,
                    label: 'Exporter\nun rapport',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const ReportsExportScreen())),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Derniers dons de l'église
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Derniers dons',
                    style:
                        TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                TextButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const ChurchDonationsScreen())),
                  child: const Text('Voir tout'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            donationsAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, _) => const Text('Impossible de charger les dons.',
                  style: TextStyle(color: Colors.redAccent)),
              data: (donations) {
                if (donations.isEmpty) {
                  return const Text("Aucun don reçu pour l'instant.",
                      style: TextStyle(color: AppColors.textSecondary));
                }
                return Column(
                  children: donations
                      .take(3)
                      .map((d) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: DonationCard(donation: d),
                          ))
                      .toList(),
                );
              },
            ),

            const SizedBox(height: 28),

            // Derniers retraits
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Mes retraits',
                    style:
                        TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                TextButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const WithdrawalHistoryScreen())),
                  child: const Text('Voir tout'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            withdrawalsAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, _) => const Text(
                  'Impossible de charger les retraits.',
                  style: TextStyle(color: Colors.redAccent)),
              data: (withdrawals) {
                if (withdrawals.isEmpty) {
                  return const Text('Aucune demande de retrait.',
                      style: TextStyle(color: AppColors.textSecondary));
                }
                return Column(
                  children: withdrawals.take(3).map((w) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text('${w.amount.toStringAsFixed(0)} FCFA',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700)),
                            ),
                            WithdrawalStatusBadge(status: w.status),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.brandGreen),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
