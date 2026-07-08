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

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      id: map['id'] ?? '',
      transactionId: map['transactionId'] ?? '',
      paymentMethod: map['paymentMethod'] ?? '',
      customerPhone: map['customerPhone'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      ligdiCashReference: map['ligdiCashReference'] ?? '',
      status: map['status'] ?? '',
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transactionId': transactionId,
      'paymentMethod': paymentMethod,
      'customerPhone': customerPhone,
      'amount': amount,
      'ligdiCashReference': ligdiCashReference,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
