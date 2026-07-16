import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../deacon/deacon_home_screen.dart';
import '../donor/donor_home_screen.dart';
import '../pastor/pastor_dashboard_screen.dart';
import '../treasure/treasure_dashboard_screen.dart';
// ignore: duplicate_import
import '../treasure/treasure_dashboard_screen.dart';

/// Point d'entrée unique après connexion. Affiche l'écran d'accueil
/// correspondant au rôle de l'utilisateur — équivalent mobile du
/// découpage pages/super-admin vs pages/church-admin du web_admin.
class RoleRouterScreen extends ConsumerWidget {
  const RoleRouterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    if (auth.isLoading || auth.user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    switch (auth.user!.role) {
      case UserRole.pastor:
        return const PastorDashboardScreen();
      case UserRole.treasurer:
        return const TreasurerDashboardScreen();
      case UserRole.deacon:
        return const DeaconHomeScreen();
      case UserRole.donor:
        return const DonorHomeScreen();
    }
  }
}
