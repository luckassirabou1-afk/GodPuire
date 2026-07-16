enum WithdrawalStatus { pending, approved, rejected, completed }

extension WithdrawalStatusX on WithdrawalStatus {
  static WithdrawalStatus fromString(String value) {
    switch (value) {
      case 'approved':
        return WithdrawalStatus.approved;
      case 'rejected':
        return WithdrawalStatus.rejected;
      case 'completed':
        return WithdrawalStatus.completed;
      case 'pending':
      default:
        return WithdrawalStatus.pending;
    }
  }

  String get label {
    switch (this) {
      case WithdrawalStatus.pending:
        return 'En attente de validation';
      case WithdrawalStatus.approved:
        return 'Approuvé — en cours';
      case WithdrawalStatus.rejected:
        return 'Rejeté';
      case WithdrawalStatus.completed:
        return 'Terminé';
    }
  }
}

/// Demande de retrait initiée par le trésorier, à valider par le pasteur.
class WithdrawalModel {
  final String id;
  final double amount;
  final WithdrawalStatus status;
  final String? reason;
  final DateTime requestedAt;
  final DateTime? decidedAt;
  final String? treasurerName; // rempli uniquement dans la vue pasteur

  const WithdrawalModel({
    required this.id,
    required this.amount,
    required this.status,
    this.reason,
    required this.requestedAt,
    this.decidedAt,
    this.treasurerName,
  });

  factory WithdrawalModel.fromJson(Map<String, dynamic> json) {
    return WithdrawalModel(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: WithdrawalStatusX.fromString(json['status'] as String),
      reason: json['reason'] as String?,
      requestedAt: DateTime.parse(json['requested_at'] as String),
      decidedAt: json['decided_at'] != null
          ? DateTime.parse(json['decided_at'] as String)
          : null,
      treasurerName: json['treasurer_name'] as String?,
    );
  }
}
