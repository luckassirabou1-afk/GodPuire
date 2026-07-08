import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/common/custom_button.dart';

class WaitingValidatorScreen extends StatelessWidget {
  const WaitingValidatorScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.hourglass_top_rounded,
                size: 150,
                color: AppColors.secondary,
              ),
              const SizedBox(height: 40),
              const Text(
                'Compte en attente',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                "Votre demande d'inscription a bien été enregistrée.\n\nVotre compte doit être validé par l'administrateur général.\n\nVous recevrez une notification dès l'activation de votre compte.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 50),
              CustomButton(
                text: "Vérifier le statut",
                onPressed: () {},
              ),
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Déconnexion',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
