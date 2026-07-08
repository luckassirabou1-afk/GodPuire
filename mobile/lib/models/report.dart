enum ReportType { daily, weekly, monthly, yearly }

class Report {
  final String id;
  final String churchId;
  final ReportType type;
  final double totalIncome;
  final double totalExpenses;
  final double balance;
  final DateTime generatedAt;

  Report({
    required this.id,
    required this.churchId,
    required this.type,
    required this.totalIncome,
    required this.totalExpenses,
    required this.balance,
    required this.generatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'churchId': churchId,
      'type': type.name,
      'totalIncome': totalIncome,
      'totalExpenses': totalExpenses,
      'balance': balance,
      'generatedAt': generatedAt.toIso8601String(),
    };
  }

  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'],
      churchId: map['churchId'],
      type: ReportType.values.firstWhere(
        (e) => e.name == map['type'],
      ),
      totalIncome: map['totalIncome'].toDouble(),
      totalExpenses: map['totalExpenses'].toDouble(),
      balance: map['balance'].toDouble(),
      generatedAt: DateTime.parse(map['generatedAt']),
    );
  }
}
