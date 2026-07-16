/// Reçu généré par le backend après confirmation d'un don. Le mobile ne
/// génère jamais le PDF lui-même — il ne fait que le télécharger via
/// GET /receipts/:id/download (voir file_download_service.dart).
class ReceiptModel {
  final String id;
  final String donationId;
  final double amount;
  final String categoryName;
  final String donorName;
  final String churchName;
  final DateTime issuedAt;

  const ReceiptModel({
    required this.id,
    required this.donationId,
    required this.amount,
    required this.categoryName,
    required this.donorName,
    required this.churchName,
    required this.issuedAt,
  });

  factory ReceiptModel.fromJson(Map<String, dynamic> json) {
    return ReceiptModel(
      id: json['id'] as String,
      donationId: json['donation_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      categoryName: json['category_name'] as String? ?? '',
      donorName: json['donor_name'] as String? ?? '',
      churchName: json['church_name'] as String? ?? '',
      issuedAt: DateTime.parse(json['issued_at'] as String),
    );
  }
}
