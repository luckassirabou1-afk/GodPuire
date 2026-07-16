import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/treasurer_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/withdrawal_status_badge.dart';

class WithdrawalHistoryScreen extends ConsumerWidget {
  const WithdrawalHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final withdrawalsAsync = ref.watch(withdrawalHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Historique des retraits')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(withdrawalHistoryProvider.future),
        child: withdrawalsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => ListView(
            children: const [
              SizedBox(height: 120),
              Center(
                child: Text('Impossible de charger les retraits.',
                    style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
          data: (withdrawals) {
            if (withdrawals.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Text('Aucune demande de retrait pour le moment.',
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ],
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: withdrawals.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final w = withdrawals[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${w.amount.toStringAsFixed(0)} FCFA',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w800, fontSize: 16)),
                            const SizedBox(height: 4),
                            Text(
                              '${w.requestedAt.day.toString().padLeft(2, '0')}/${w.requestedAt.month.toString().padLeft(2, '0')}/${w.requestedAt.year}',
                              style: const TextStyle(
                                  color: AppColors.textSecondary, fontSize: 12),
                            ),
                            if (w.reason != null && w.reason!.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(w.reason!,
                                  style: const TextStyle(fontSize: 13)),
                            ],
                          ],
                        ),
                      ),
                      WithdrawalStatusBadge(status: w.status),
                    ],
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
