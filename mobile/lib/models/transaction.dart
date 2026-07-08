class Transaction {
  final String id;

  final String churchId;

  final String? donationId;

  final String reference;

  final String type;

  final double amount;

  final double platformFee;

  final double netAmount;

  final String paymentMethod;

  final String status;

  final DateTime createdAt;

  Transaction({
    required this.id,
    required this.churchId,
    this.donationId,
    required this.reference,
    required this.type,
    required this.amount,
    required this.platformFee,
    required this.netAmount,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
  });

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] ?? '',
      churchId: map['churchId'] ?? '',
      donationId: map['donationId'],
      reference: map['reference'] ?? '',
      type: map['type'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      platformFee: (map['platformFee'] ?? 0).toDouble(),
      netAmount: (map['netAmount'] ?? 0).toDouble(),
      paymentMethod: map['paymentMethod'] ?? '',
      status: map['status'] ?? '',
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'churchId': churchId,
      'donationId': donationId,
      'reference': reference,
      'type': type,
      'amount': amount,
      'platformFee': platformFee,
      'netAmount': netAmount,
      'paymentMethod': paymentMethod,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
