enum PaymentMethod { orangeMoney, moovMoney, card }

extension PaymentMethodX on PaymentMethod {
  String get value {
    switch (this) {
      case PaymentMethod.orangeMoney:
        return 'orange_money';
      case PaymentMethod.moovMoney:
        return 'moov_money';
      case PaymentMethod.card:
        return 'card';
    }
  }

  String get label {
    switch (this) {
      case PaymentMethod.orangeMoney:
        return 'Orange Money';
      case PaymentMethod.moovMoney:
        return 'Moov Money';
      case PaymentMethod.card:
        return 'Carte bancaire';
    }
  }

  String get emoji {
    switch (this) {
      case PaymentMethod.orangeMoney:
        return '🟠';
      case PaymentMethod.moovMoney:
        return '🔵';
      case PaymentMethod.card:
        return '💳';
    }
  }
}

enum DonationStatus { pending, completed, failed }

extension DonationStatusX on DonationStatus {
  static DonationStatus fromString(String value) {
    switch (value) {
      case 'completed':
        return DonationStatus.completed;
      case 'failed':
        return DonationStatus.failed;
      case 'pending':
      default:
        return DonationStatus.pending;
    }
  }

  String get label {
    switch (this) {
      case DonationStatus.completed:
        return 'Confirmé';
      case DonationStatus.failed:
        return 'Échoué';
      case DonationStatus.pending:
        return 'En attente';
    }
  }
}

/// Un don effectué par un fidèle.
class DonationModel {
  final String id;
  final double amount;
  final String categoryId;
  final String categoryName;
  final DonationStatus status;
  final PaymentMethod paymentMethod;
  final DateTime createdAt;
  final String? receiptId;

  const DonationModel({
    required this.id,
    required this.amount,
    required this.categoryId,
    required this.categoryName,
    required this.status,
    required this.paymentMethod,
    required this.createdAt,
    this.receiptId,
  });

  factory DonationModel.fromJson(Map<String, dynamic> json) {
    return DonationModel(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      categoryId: json['category_id'] as String,
      categoryName: json['category_name'] as String? ?? '',
      status: DonationStatusX.fromString(json['status'] as String),
      paymentMethod: _paymentMethodFromString(json['payment_method'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      receiptId: json['receipt_id'] as String?,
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
