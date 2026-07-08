import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/member.dart';

/// Couche d'accès aux données des membres (collection `members`).
class MemberRepository {
  MemberRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _collection = 'members';

  CollectionReference<Map<String, dynamic>> get _members =>
      _firestore.collection(_collection);

  /// Ajoute (ou remplace) un membre.
  Future<void> addMember(Member member) async {
    try {
      await _members.doc(member.id).set(member.toMap());
    } catch (e) {
      throw Exception('Erreur lors de l\'ajout du membre : $e');
    }
  }

  /// Récupère un membre par son identifiant.
  Future<Member?> getMemberById(String memberId) async {
    try {
      final doc = await _members.doc(memberId).get();

      if (!doc.exists) return null;

      return Member.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Erreur lors du chargement du membre : $e');
    }
  }

  /// Tous les membres d'une église.
  Future<List<Member>> getChurchMembers(String churchId) async {
    try {
      final snapshot =
          await _members.where('churchId', isEqualTo: churchId).get();

      return snapshot.docs.map((doc) => Member.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des membres : $e');
    }
  }

  /// Membres actifs d'une église.
  Future<List<Member>> getActiveMembers(String churchId) async {
    try {
      final snapshot = await _members
          .where('churchId', isEqualTo: churchId)
          .where('isActive', isEqualTo: true)
          .get();

      return snapshot.docs.map((doc) => Member.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des membres actifs : $e');
    }
  }

  /// Membres en attente d'approbation.
  Future<List<Member>> getPendingMembers(String churchId) async {
    try {
      final snapshot = await _members
          .where('churchId', isEqualTo: churchId)
          .where('isApproved', isEqualTo: false)
          .get();

      return snapshot.docs.map((doc) => Member.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Erreur lors du chargement des membres en attente : $e');
    }
  }

  /// Membre associé à un compte utilisateur.
  Future<Member?> getMemberByUserId(String userId) async {
    try {
      final snapshot =
          await _members.where('userId', isEqualTo: userId).limit(1).get();

      if (snapshot.docs.isEmpty) return null;

      return Member.fromMap(snapshot.docs.first.data());
    } catch (e) {
      throw Exception('Erreur lors du chargement du membre : $e');
    }
  }

  /// Met à jour un membre.
  Future<void> updateMember(Member member) async {
    try {
      await _members.doc(member.id).update(member.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour du membre : $e');
    }
  }

  /// Approuve un membre.
  Future<void> approveMember(String memberId) async {
    try {
      await _members.doc(memberId).update({'isApproved': true});
    } catch (e) {
      throw Exception('Erreur lors de l\'approbation du membre : $e');
    }
  }

  /// Désactive un membre.
  Future<void> deactivateMember(String memberId) async {
    try {
      await _members.doc(memberId).update({'isActive': false});
    } catch (e) {
      throw Exception('Erreur lors de la désactivation du membre : $e');
    }
  }

  /// Réactive un membre.
  Future<void> activateMember(String memberId) async {
    try {
      await _members.doc(memberId).update({'isActive': true});
    } catch (e) {
      throw Exception('Erreur lors de la réactivation du membre : $e');
    }
  }

  /// Supprime définitivement un membre.
  Future<void> deleteMember(String memberId) async {
    try {
      await _members.doc(memberId).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression du membre : $e');
    }
  }

  /// Recherche des membres d'une église par nom (filtrage côté client).
  Future<List<Member>> searchMembers({
    required String churchId,
    required String keyword,
  }) async {
    try {
      final members = await getChurchMembers(churchId);

      final query = keyword.trim().toLowerCase();
      if (query.isEmpty) return members;

      return members
          .where((m) => m.fullName.toLowerCase().contains(query))
          .toList();
    } catch (e) {
      throw Exception('Erreur lors de la recherche des membres : $e');
    }
  }

  /// Flux temps réel des membres d'une église.
  Stream<List<Member>> streamChurchMembers(String churchId) {
    return _members.where('churchId', isEqualTo: churchId).snapshots().map(
          (snapshot) =>
              snapshot.docs.map((doc) => Member.fromMap(doc.data())).toList(),
        );
  }

  /// Nombre total de membres d'une église.
  Future<int> getMemberCount(String churchId) async {
    try {
      final snapshot =
          await _members.where('churchId', isEqualTo: churchId).get();

      return snapshot.docs.length;
    } catch (e) {
      throw Exception('Erreur lors du comptage des membres : $e');
    }
  }
}
