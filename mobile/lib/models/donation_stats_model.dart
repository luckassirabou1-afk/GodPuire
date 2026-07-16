/// Un point de la courbe d'évolution des dons (ex: un mois donné).
class DonationStatsPoint {
  final String label; // ex: "Jan", "Fév"...
  final double amount;

  const DonationStatsPoint({required this.label, required this.amount});

  factory DonationStatsPoint.fromJson(Map<String, dynamic> json) {
    return DonationStatsPoint(
      label: json['label'] as String,
      amount: (json['amount'] as num).toDouble(),
    );
  }
}
