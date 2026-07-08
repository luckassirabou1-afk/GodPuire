import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/report.dart';

/// Couche d'accès aux données des rapports financiers (collection `reports`).
class ReportRepository {
  ReportRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collection = 'reports';

  CollectionReference<Map<String, dynamic>> get _reports =>
      _firestore.collection(_collection);

  /// Enregistre un rapport.
  Future<void> addReport(Report report) async {
    try {
      await _reports.doc(report.id).set(report.toMap());
    } catch (e) {
      throw Exception('Erreur lors de l\'enregistrement du rapport : $e');
    }
  }

  /// Récupère un rapport par son identifiant.
  Future<Report?> getReportById(String reportId) async {
    try {
      final doc = await _reports.doc(reportId).get();

      if (!doc.exists) return null;

      return Report.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Erreur lors du chargement du rapport : $e');
    }
  }

  /// Tous les rapports d'une église.
  Future<List<Report>> getChurchReports(String churchId) async {
    try {
      final snapshot = await _reports
          .where('churchId', isEqualTo: churchId)
          .orderBy('generatedAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => Report.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des rapports : $e');
    }
  }

  /// Rapports d'une église filtrés par type.
  Future<List<Report>> getReportsByType({
    required String churchId,
    required ReportType type,
  }) async {
    try {
      final snapshot = await _reports
          .where('churchId', isEqualTo: churchId)
          .where('type', isEqualTo: type.name)
          .orderBy('generatedAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => Report.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des rapports par type : $e');
    }
  }

  /// Récupère le dernier rapport généré pour une église.
  Future<Report?> getLatestReport(String churchId) async {
    try {
      final snapshot = await _reports
          .where('churchId', isEqualTo: churchId)
          .orderBy('generatedAt', descending: true)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) return null;

      return Report.fromMap(snapshot.docs.first.data());
    } catch (e) {
      throw Exception('Erreur lors du chargement du dernier rapport : $e');
    }
  }

  /// Met à jour un rapport.
  Future<void> updateReport(Report report) async {
    try {
      await _reports.doc(report.id).update(report.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour du rapport : $e');
    }
  }

  /// Supprime un rapport.
  Future<void> deleteReport(String reportId) async {
    try {
      await _reports.doc(reportId).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression du rapport : $e');
    }
  }

  /// Flux temps réel des rapports d'une église.
  Stream<List<Report>> streamChurchReports(String churchId) {
    return _reports
        .where('churchId', isEqualTo: churchId)
        .orderBy('generatedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Report.fromMap(doc.data())).toList(),
        );
  }
}
