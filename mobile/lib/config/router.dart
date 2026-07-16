import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../screens/auth/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_role_picker_screen.dart';
import '../screens/auth/register_donor_screen.dart';
import '../screens/auth/register_with_invitation_screen.dart';
import '../screens/auth/role_router_screen.dart';

/// Fait rejouer le `redirect` de GoRouter à chaque changement d'état
/// d'authentification (connexion, déconnexion, profil chargé...).
class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier(Ref ref) {
    ref.listen(authProvider, (previous, next) => notifyListeners());
  }
}

/// Routeur unique de l'application. Toute la logique de protection des
/// routes par rôle passe par ici, comme le ProtectedRoute.tsx du web_admin.
final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _AuthRefreshNotifier(ref);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final onSplash = state.matchedLocation == '/';
      final onAuthPage = state.matchedLocation == '/login' ||
          state.matchedLocation.startsWith('/register');

      // Le splash gère lui-même son affichage (boutons connexion/inscription).
      if (onSplash) return null;

      // Non connecté et sur une page protégée -> renvoyer vers le login.
      if (!auth.isAuthenticated && !onAuthPage) return '/login';

      // Déjà connecté mais sur une page d'auth -> renvoyer vers l'accueil.
      if (auth.isAuthenticated && onAuthPage) return '/home';

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterRolePickerScreen(),
      ),
      GoRoute(
        path: '/register/donor',
        builder: (context, state) => const RegisterDonorScreen(),
      ),
      GoRoute(
        path: '/register/invitation',
        builder: (context, state) => const RegisterWithInvitationScreen(),
      ),
      GoRoute(
          path: '/home', builder: (context, state) => const RoleRouterScreen()),
    ],
  );
});
