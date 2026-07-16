enum ReportPeriod { monthly, quarterly, annual }

extension ReportPeriodX on ReportPeriod {
  String get value {
    switch (this) {
      case ReportPeriod.monthly:
        return 'monthly';
      case ReportPeriod.quarterly:
        return 'quarterly';
      case ReportPeriod.annual:
        return 'annual';
    }
  }

  String get label {
    switch (this) {
      case ReportPeriod.monthly:
        return 'Mensuel';
      case ReportPeriod.quarterly:
        return 'Trimestriel';
      case ReportPeriod.annual:
        return 'Annuel';
    }
  }
}

enum ReportFormat { pdf, xlsx }

extension ReportFormatX on ReportFormat {
  String get value => this == ReportFormat.pdf ? 'pdf' : 'xlsx';

  String get label => this == ReportFormat.pdf ? 'PDF' : 'Excel';

  String get emoji => this == ReportFormat.pdf ? '📄' : '📊';
}

/// Résumé financier de l'église, affiché sur le tableau de bord du trésorier.
class TreasurerSummaryModel {
  final double balance;
  final double totalThisMonth;
  final int pendingWithdrawals;

  const TreasurerSummaryModel({
    required this.balance,
    required this.totalThisMonth,
    required this.pendingWithdrawals,
  });

  factory TreasurerSummaryModel.fromJson(Map<String, dynamic> json) {
    return TreasurerSummaryModel(
      balance: (json['balance'] as num).toDouble(),
      totalThisMonth: (json['total_this_month'] as num).toDouble(),
      pendingWithdrawals: json['pending_withdrawals'] as int? ?? 0,
    );
  }
}
