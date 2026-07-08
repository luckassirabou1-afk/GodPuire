import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/payment_model.dart';

/// Couche d'accès aux données des paiements (collection `payments`).
class PaymentRepository {
  PaymentRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collection = 'payments';

  CollectionReference<Map<String, dynamic>> get _payments =>
      _firestore.collection(_collection);

  /// Enregistre un paiement.
  Future<void> addPayment(Payment payment) async {
    try {
      await _payments.doc(payment.id).set(payment.toMap());
    } catch (e) {
      throw Exception('Erreur lors de l\'enregistrement du paiement : $e');
    }
  }

  /// Récupère un paiement par son identifiant.
  Future<Payment?> getPaymentById(String paymentId) async {
    try {
      final doc = await _payments.doc(paymentId).get();

      if (!doc.exists) return null;

      return Payment.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Erreur lors du chargement du paiement : $e');
    }
  }

  /// Récupère le paiement associé à une transaction.
  Future<Payment?> getPaymentByTransactionId(String transactionId) async {
    try {
      final snapshot = await _payments
          .where('transactionId', isEqualTo: transactionId)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) return null;

      return Payment.fromMap(snapshot.docs.first.data());
    } catch (e) {
      throw Exception('Erreur lors du chargement du paiement : $e');
    }
  }

  /// Récupère les paiements par statut.
  Future<List<Payment>> getPaymentsByStatus(String status) async {
    try {
      final snapshot = await _payments
          .where('status', isEqualTo: status)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => Payment.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des paiements : $e');
    }
  }

  /// Met à jour le statut d'un paiement.
  Future<void> updatePaymentStatus({
    required String paymentId,
    required String status,
  }) async {
    try {
      await _payments.doc(paymentId).update({'status': status});
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour du paiement : $e');
    }
  }

  /// Supprime un paiement.
  Future<void> deletePayment(String paymentId) async {
    try {
      await _payments.doc(paymentId).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression du paiement : $e');
    }
  }

  /// Flux temps réel des paiements par statut.
  Stream<List<Payment>> streamPaymentsByStatus(String status) {
    return _payments
        .where('status', isEqualTo: status)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Payment.fromMap(doc.data())).toList(),
        );
  }
}
