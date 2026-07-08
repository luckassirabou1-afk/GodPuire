import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user.dart';

/// Couche d'accès aux données d'authentification.
///
/// Encapsule Firebase Authentication ainsi que la collection `users`
/// de Firestore afin d'exposer une API métier claire au reste de
/// l'application (providers, écrans).
class AuthRepository {
  AuthRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  static const String _collection = 'users';

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection(_collection);

  /// Utilisateur Firebase actuellement connecté.
  User? get currentUser => _auth.currentUser;

  /// Indique si un utilisateur est connecté.
  bool get isLoggedIn => currentUser != null;

  /// Flux de l'état d'authentification.
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  /// Inscription avec email et mot de passe.
  Future<UserCredential> register({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthError(e));
    } catch (e) {
      throw Exception('Une erreur est survenue lors de l\'inscription : $e');
    }
  }

  /// Connexion avec email et mot de passe.
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthError(e));
    } catch (e) {
      throw Exception('Une erreur est survenue lors de la connexion : $e');
    }
  }

  /// Déconnexion.
  Future<void> logout() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw Exception('Erreur lors de la déconnexion : $e');
    }
  }

  /// Envoi d'un email de réinitialisation du mot de passe.
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthError(e));
    }
  }

  /// Enregistre le profil utilisateur dans Firestore.
  Future<void> saveUser(AppUser user) async {
    try {
      await _users.doc(user.id).set(user.toMap());
    } catch (e) {
      throw Exception('Erreur lors de l\'enregistrement de l\'utilisateur : $e');
    }
  }

  /// Met à jour le profil utilisateur.
  Future<void> updateUser(AppUser user) async {
    try {
      await _users.doc(user.id).update(user.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour de l\'utilisateur : $e');
    }
  }

  /// Récupère le profil d'un utilisateur par son identifiant.
  Future<AppUser?> getUser(String uid) async {
    try {
      final doc = await _users.doc(uid).get();

      if (!doc.exists) return null;

      return AppUser.fromMap(doc.data()!);
    } catch (e) {
      throw Exception('Erreur lors du chargement de l\'utilisateur : $e');
    }
  }

  /// Récupère le profil de l'utilisateur actuellement connecté.
  Future<AppUser?> getCurrentAppUser() async {
    final user = currentUser;
    if (user == null) return null;
    return getUser(user.uid);
  }

  /// Supprime le profil d'un utilisateur de Firestore.
  Future<void> deleteUser(String uid) async {
    try {
      await _users.doc(uid).delete();
    } catch (e) {
      throw Exception('Erreur lors de la suppression de l\'utilisateur : $e');
    }
  }

  /// Traduit les codes d'erreur Firebase en messages lisibles.
  String _handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Utilisateur introuvable';
      case 'wrong-password':
        return 'Mot de passe incorrect';
      case 'invalid-email':
        return 'Adresse email invalide';
      case 'email-already-in-use':
        return 'Cet email est déjà utilisé';
      case 'weak-password':
        return 'Mot de passe trop faible';
      case 'network-request-failed':
        return 'Vérifiez votre connexion Internet';
      case 'invalid-credential':
        return 'Identifiants invalides';
      case 'too-many-requests':
        return 'Trop de tentatives. Réessayez plus tard';
      default:
        return e.message ?? 'Erreur inconnue';
    }
  }
}
