import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/member.dart';

class MemberService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final String _collection = 'members';

  /// Ajouter un membre
  Future<void> addMember(Member member) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(member.id)
          .set(member.toMap());
    } catch (e) {
      throw Exception(
        'Erreur lors de l\'ajout du membre : $e',
      );
    }
  }

  /// Obtenir un membre par son ID
  Future<Member?> getMemberById(String memberId) async {
    try {
      final doc = await _firestore.collection(_collection).doc(memberId).get();

      if (!doc.exists) return null;

      return Member.fromMap(doc.data()!);
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement du membre : $e',
      );
    }
  }

  /// Tous les membres d'une église
  Future<List<Member>> getChurchMembers(
    String churchId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('churchId', isEqualTo: churchId)
          .get();

      return snapshot.docs.map((doc) => Member.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des membres : $e',
      );
    }
  }

  /// Membres actifs uniquement
  Future<List<Member>> getActiveMembers(
    String churchId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('churchId', isEqualTo: churchId)
          .where('isActive', isEqualTo: true)
          .get();

      return snapshot.docs.map((doc) => Member.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception(
        'Erreur lors du chargement des membres actifs : $e',
      );
    }
  }

  /// Mise à jour d'un membre
  Future<void> updateMember(Member member) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(member.id)
          .update(member.toMap());
    } catch (e) {
      throw Exception(
        'Erreur lors de la mise à jour : $e',
      );
    }
  }

  /// Désactiver un membre
  Future<void> deactivateMember(
    String memberId,
  ) async {
    try {
      await _firestore.collection(_collection).doc(memberId).update({
        'isActive': false,
      });
    } catch (e) {
      throw Exception(
        'Erreur lors de la désactivation : $e',
      );
    }
  }

  /// Réactiver un membre
  Future<void> activateMember(
    String memberId,
  ) async {
    try {
      await _firestore.collection(_collection).doc(memberId).update({
        'isActive': true,
      });
    } catch (e) {
      throw Exception(
        'Erreur lors de la réactivation : $e',
      );
    }
  }

  /// Recherche des membres d'une église
  /// (Pour l'instant retourne simplement tous les membres)
  Future<List<Member>> searchMembers({
    required String churchId,
    required String keyword,
  }) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('churchId', isEqualTo: churchId)
          .get();

      return snapshot.docs.map((doc) => Member.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception(
        'Erreur lors de la recherche : $e',
      );
    }
  }

  /// Flux temps réel des membres
  Stream<List<Member>> streamChurchMembers(
    String churchId,
  ) {
    return _firestore
        .collection(_collection)
        .where('churchId', isEqualTo: churchId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => Member.fromMap(doc.data()),
              )
              .toList(),
        );
  }

  /// Nombre total de membres
  Future<int> getMemberCount(
    String churchId,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('churchId', isEqualTo: churchId)
          .get();

      return snapshot.docs.length;
    } catch (e) {
      throw Exception(
        'Erreur lors du comptage : $e',
      );
    }
  }
}
