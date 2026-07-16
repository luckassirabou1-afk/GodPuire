import 'package:flutter/material.dart';
import '../models/withdrawal_model.dart';
import '../theme/app_colors.dart';

class WithdrawalStatusBadge extends StatelessWidget {
  final WithdrawalStatus status;

  const WithdrawalStatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case WithdrawalStatus.pending:
        return AppColors.brandGold;
      case WithdrawalStatus.approved:
        return const Color(0xFF1976D2);
      case WithdrawalStatus.completed:
        return const Color(0xFF2E7D32);
      case WithdrawalStatus.rejected:
        return Colors.redAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style:
            TextStyle(color: _color, fontSize: 12, fontWeight: FontWeight.w700),
      ),
    );
  }
}
