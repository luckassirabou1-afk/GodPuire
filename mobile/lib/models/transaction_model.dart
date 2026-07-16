import 'donation_model.dart';

/// Une Transaction représente le détail technique du paiement LigdiCash
/// lié à un don (Don et Transaction sont volontairement séparés : le Don
/// est le geste du fidèle, la Transaction porte les champs spécifiques à
/// LigdiCash et la logique de commission).
///
/// Barème de commission appliqué par le backend :
/// - 0%   pour les dîmes
/// - 1%   pour un don standard d'un fidèle
/// - 2.5% pour une transaction initiée par l'église elle-même
class TransactionModel {
  final String id;
  final String donationId;
  final double grossAmount; // montant brut donné par le fidèle
  final double commissionRate; // ex: 0.0, 0.01, 0.025
  final double commissionAmount;
  final double netAmount; // montant réellement crédité à l'église
  final PaymentMethod paymentMethod;
  final String ligdicashReference;
  final DateTime processedAt;

  const TransactionModel({
    required this.id,
    required this.donationId,
    required this.grossAmount,
    required this.commissionRate,
    required this.commissionAmount,
    required this.netAmount,
    required this.paymentMethod,
    required this.ligdicashReference,
    required this.processedAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      donationId: json['donation_id'] as String,
      grossAmount: (json['gross_amount'] as num).toDouble(),
      commissionRate: (json['commission_rate'] as num).toDouble(),
      commissionAmount: (json['commission_amount'] as num).toDouble(),
      netAmount: (json['net_amount'] as num).toDouble(),
      paymentMethod: _paymentMethodFromString(json['payment_method'] as String),
      ligdicashReference: json['ligdicash_reference'] as String? ?? '',
      processedAt: DateTime.parse(json['processed_at'] as String),
    );
  }

  static PaymentMethod _paymentMethodFromString(String value) {
    switch (value) {
      case 'moov_money':
        return PaymentMethod.moovMoney;
      case 'card':
        return PaymentMethod.card;
      case 'orange_money':
      default:
        return PaymentMethod.orangeMoney;
    }
  }
}
