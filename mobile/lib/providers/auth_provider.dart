import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../services/api_client.dart';
import '../services/firebase_auth_service.dart';

final firebaseAuthServiceProvider = Provider<FirebaseAuthService>((ref) {
  return FirebaseAuthService();
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.read(firebaseAuthServiceProvider));
});

/// État d'authentification de l'app.
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final UserModel? user;
  final String? errorMessage;

  const AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.user,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    UserModel? user,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});

class AuthNotifier extends StateNotifier<AuthState> {
  final Ref _ref;

  AuthNotifier(this._ref) : super(const AuthState()) {
    // Si Firebase a déjà une session valide au démarrage, on récupère le profil.
    final firebaseUser = _ref.read(firebaseAuthServiceProvider).currentUser;
    if (firebaseUser != null) {
      fetchCurrentUser();
    }
  }

  FirebaseAuthService get _authService =>
      _ref.read(firebaseAuthServiceProvider);
  ApiClient get _api => _ref.read(apiClientProvider);

  /// Récupère le profil applicatif (rôle, église) depuis le backend.
  /// À appeler juste après une connexion/inscription réussie.
  Future<void> fetchCurrentUser() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final data = await _api.get('/users/me');
      final user = UserModel.fromJson(data as Map<String, dynamic>);
      state =
          state.copyWith(isLoading: false, isAuthenticated: true, user: user);
    } on ApiException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
    }
  }

  Future<bool> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      await _authService.signInWithEmail(email: email, password: password);
      await fetchCurrentUser();
      return state.isAuthenticated;
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(
          isLoading: false, errorMessage: FirebaseAuthService.friendlyError(e));
      return false;
    }
  }

  /// Inscription d'un fidèle : crée le compte Firebase, puis le profil
  /// applicatif côté backend avec l'église choisie.
  Future<bool> registerDonor({
    required String fullName,
    required String phone,
    required String email,
    required String password,
    required String churchId,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      await _authService.createAccountWithEmail(
          email: email, password: password);
      await _api.post('/users/register-donor', data: {
        'full_name': fullName,
        'phone': phone,
        'church_id': churchId,
      });
      await fetchCurrentUser();
      return state.isAuthenticated;
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(
          isLoading: false, errorMessage: FirebaseAuthService.friendlyError(e));
      return false;
    } on ApiException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return false;
    }
  }

  /// Inscription d'un trésorier ou diacre via un code d'invitation
  /// généré par le pasteur.
  Future<bool> registerWithInvitation({
    required String fullName,
    required String phone,
    required String email,
    required String password,
    required String invitationCode,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      await _authService.createAccountWithEmail(
          email: email, password: password);
      await _api.post('/invitations/$invitationCode/redeem', data: {
        'full_name': fullName,
        'phone': phone,
      });
      await fetchCurrentUser();
      return state.isAuthenticated;
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(
          isLoading: false, errorMessage: FirebaseAuthService.friendlyError(e));
      return false;
    } on ApiException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
    state = const AuthState();
  }
}
