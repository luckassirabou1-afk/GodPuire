import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Utilisateur actuellement connecté
  User? get currentUser => _auth.currentUser;

  /// Vérifier si un utilisateur est connecté
  bool get isLoggedIn => currentUser != null;

  String? get collection => null;

  /// Flux d'authentification
  Stream<User?> authStateChanges() {
    return _auth.authStateChanges();
  }

  /// Inscription
  Future<UserCredential> register({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthError(e));
    } catch (e) {
      throw Exception('Une erreur est survenue.');
    }
  }

  /// Connexion
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthError(e));
    } catch (e) {
      throw Exception('Une erreur est survenue.');
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// Réinitialisation du mot de passe
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(
        email: email.trim(),
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthError(e));
    }
  }

  /// Sauvegarder l'utilisateur dans Firestore
  Future<void> saveUser(AppUser user) async {
    await _firestore.collection('users').doc(user.id).set(user.toMap());
  }

  /// Mettre à jour un utilisateur
  Future<void> updateUser(AppUser user) async {
    await _firestore.collection('users').doc(user.id).update(user.toMap());
  }

  /// Récupérer les données d'un utilisateur
  Future<AppUser?> getUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();

    if (!doc.exists) {
      return null;
    }

    return AppUser.fromMap(doc.data()!);
  }

  /// Réactiver un membre
  Future<void> activateMember(String memberId) async {
    try {
      await _firestore.collection(collection!).doc(memberId).update({
        'isActive': true,
      });
    } catch (e) {
      throw Exception(
        'Erreur lors de la réactivation du membre : $e',
      );
    }
  }

  /// Gestion des erreurs Firebase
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
