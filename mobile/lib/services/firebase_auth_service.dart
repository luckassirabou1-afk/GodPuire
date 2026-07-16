import 'package:firebase_auth/firebase_auth.dart';

/// Encapsule Firebase Auth. Aucune logique métier ici (rôle, église, etc.) —
/// ça, c'est le backend qui le gère via /api/v1/users/me.
class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  /// Retourne le token JWT Firebase à envoyer au backend (header Authorization).
  Future<String?> getIdToken() async {
    return _auth.currentUser?.getIdToken();
  }

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> createAccountWithEmail({
    required String email,
    required String password,
  }) {
    return _auth.createUserWithEmailAndPassword(
        email: email, password: password);
  }

  Future<void> signOut() => _auth.signOut();

  /// Traduit les codes d'erreur Firebase en messages compréhensibles en français.
  static String friendlyError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email ou mot de passe incorrect.';
      case 'email-already-in-use':
        return 'Un compte existe déjà avec cet email.';
      case 'weak-password':
        return 'Le mot de passe doit contenir au moins 6 caractères.';
      case 'invalid-email':
        return 'Adresse email invalide.';
      case 'network-request-failed':
        return 'Vérifiez votre connexion internet.';
      default:
        return 'Une erreur est survenue. Réessayez.';
    }
  }
}
