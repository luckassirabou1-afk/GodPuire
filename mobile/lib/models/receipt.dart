class Receipt {
  final String id;
  final String donationId;
  final String transactionId;
  final String paymentId;

  final String donorId;
  final String churchId;

  final double amount;

  final String receiptNumber;

  final String pdfUrl;

  final DateTime issuedAt;

  Receipt({
    required this.id,
    required this.donationId,
    required this.transactionId,
    required this.paymentId,
    required this.donorId,
    required this.churchId,
    required this.amount,
    required this.receiptNumber,
    required this.pdfUrl,
    required this.issuedAt,
  });

  factory Receipt.fromMap(Map<String, dynamic> map) {
    return Receipt(
      id: map['id'] ?? '',
      donationId: map['donationId'] ?? '',
      transactionId: map['transactionId'] ?? '',
      paymentId: map['paymentId'] ?? '',
      donorId: map['donorId'] ?? '',
      churchId: map['churchId'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      receiptNumber: map['receiptNumber'] ?? '',
      pdfUrl: map['pdfUrl'] ?? '',
      issuedAt: DateTime.parse(map['issuedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'donationId': donationId,
      'transactionId': transactionId,
      'paymentId': paymentId,
      'donorId': donorId,
      'churchId': churchId,
      'amount': amount,
      'receiptNumber': receiptNumber,
      'pdfUrl': pdfUrl,
      'issuedAt': issuedAt.toIso8601String(),
    };
  }
}
