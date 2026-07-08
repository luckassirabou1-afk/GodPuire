class Donation {
  final String id;

  final String userId;
  final String churchId;

  final String categoryId;

  final double amount;

  /// Commission GodPuiré
  final double platformFee;

  /// Montant réellement reçu par l'église
  final double churchAmount;

  final String paymentMethod;

  final String transactionId;

  final String status;

  final String? note;

  final DateTime createdAt;

  Donation({
    required this.id,
    required this.userId,
    required this.churchId,
    required this.categoryId,
    required this.amount,
    required this.platformFee,
    required this.churchAmount,
    required this.paymentMethod,
    required this.transactionId,
    required this.status,
    this.note,
    required this.createdAt,
  });

  factory Donation.fromMap(Map<String, dynamic> map) {
    return Donation(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      churchId: map['churchId'] ?? '',
      categoryId: map['categoryId'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      platformFee: (map['platformFee'] ?? 0).toDouble(),
      churchAmount: (map['churchAmount'] ?? 0).toDouble(),
      paymentMethod: map['paymentMethod'] ?? '',
      transactionId: map['transactionId'] ?? '',
      status: map['status'] ?? '',
      note: map['note'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'churchId': churchId,
      'categoryId': categoryId,
      'amount': amount,
      'platformFee': platformFee,
      'churchAmount': churchAmount,
      'paymentMethod': paymentMethod,
      'transactionId': transactionId,
      'status': status,
      'note': note,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
