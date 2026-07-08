class Payment {
  final String id;

  final String transactionId;

  final String paymentMethod;

  final String customerPhone;

  final double amount;

  final String ligdiCashReference;

  final String status;

  final DateTime createdAt;

  Payment({
    required this.id,
    required this.transactionId,
    required this.paymentMethod,
    required this.customerPhone,
    required this.amount,
    required this.ligdiCashReference,
    required this.status,
    required this.createdAt,
  });
}
