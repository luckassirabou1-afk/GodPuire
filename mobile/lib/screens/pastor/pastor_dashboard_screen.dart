import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/pastor_provider.dart';
import '../../providers/treasurer_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_logo.dart';
import 'generate_invitation_screen.dart';
import 'church_reports_screen.dart';
import 'withdrawal_approval_screen.dart';

class PastorDashboardScreen extends ConsumerWidget {
  const PastorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    final summaryAsync = ref.watch(treasurerSummaryProvider);
    final statsAsync = ref.watch(donationStatsProvider);
    final pendingAsync = ref.watch(pendingWithdrawalsProvider);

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
          ref.invalidate(donationStatsProvider);
          ref.invalidate(pendingWithdrawalsProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Bonjour Pasteur ${user?.fullName.split(' ').first ?? ''} 👋',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(user?.churchName ?? '',
                style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 20),

            // Solde de l'église
            summaryAsync.when(
              loading: () => const SizedBox(
                  height: 90,
                  child: Center(child: CircularProgressIndicator())),
              error: (err, _) => const Text('Impossible de charger le solde.',
                  style: TextStyle(color: Colors.redAccent)),
              data: (summary) => Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.brandGreen,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Solde de l\'église',
                        style: TextStyle(color: Colors.white70)),
                    Text(
                      '${summary.balance.toStringAsFixed(0)} FCFA',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Alerte retraits en attente
            pendingAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (pending) {
                if (pending.isEmpty) return const SizedBox.shrink();
                return InkWell(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const WithdrawalApprovalScreen())),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.brandGold.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.notifications_active,
                            color: AppColors.brandGold),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '${pending.length} demande(s) de retrait en attente de ta validation',
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 13),
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            color: AppColors.textSecondary),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Actions rapides
            Row(
              children: [
                Expanded(
                  child: _QuickAction(
                    icon: Icons.fact_check,
                    label: 'Valider les\nretraits',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const WithdrawalApprovalScreen())),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.person_add_alt,
                    label: 'Inviter\nquelqu\'un',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const GenerateInvitationScreen())),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickAction(
                    icon: Icons.description,
                    label: 'Rapports\nde l\'église',
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const ChurchReportsScreen())),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text('Évolution des dons',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: statsAsync.when(
                loading: () => const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator())),
                error: (err, _) => const SizedBox(
                  height: 100,
                  child: Center(
                    child: Text('Impossible de charger les statistiques.',
                        style: TextStyle(color: Colors.redAccent)),
                  ),
                ),
              ),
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
            Text(label,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}
