import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_logo.dart';

/// Écran d'accueil / splash de GodPuire.
///
/// Affiche le logo (icône verte + "G" jaune), le nom de la marque
/// ("God" en jaune + "Puire" en vert, sans accent sur le "é"),
/// une phrase d'accroche, puis deux boutons : "Se connecter" et
/// "Créer un compte".
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(flex: 3),

              // Logo + wordmark GodPuire
              const AppLogo(
                iconSize: 140,
                wordmarkFontSize: 40,
              ),

              const SizedBox(height: 24),

              // Phrase d'accroche
              const Text(
                'Gérez les dons de votre église en toute\ntransparence.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  color: AppColors.textSecondary,
                  height: 1.3,
                ),
              ),

              const Spacer(flex: 4),

              // Bouton principal : Se connecter
              _PrimaryButton(
                icon: '🔒',
                label: 'Se connecter',
                onTap: () => context.go('/login'),
              ),

              const SizedBox(height: 14),

              // Bouton secondaire : Créer un compte
              _SecondaryButton(
                icon: '📝',
                label: 'Créer un compte',
                onTap: () => context.go('/register'),
              ),

              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bouton plein (fond doré) — action principale.
class _PrimaryButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _PrimaryButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brandGold,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bouton contour (fond blanc) — action secondaire.
class _SecondaryButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _SecondaryButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.brandGreen,
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
