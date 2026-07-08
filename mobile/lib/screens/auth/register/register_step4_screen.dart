import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/common/custom_button.dart';

class RegisterStep4Screen extends StatelessWidget {
  const RegisterStep4Screen({super.key});

  Future<void> _saveUserRole(
      BuildContext context, String role, String church) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userRole', role);
      await prefs.setString('userChurch', church);
      await prefs.setString('isRegistered', 'true');
    } catch (e) {
      print('Erreur de sauvegarde: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Données temporaires (mock)
    // Plus tard elles viendront de Riverpod/Firebase

    const String fullName = 'Luc Kassi';
    const String phone = '+22665011054';
    const String email = 'luckassi1@15gmail.com';
    const String church = 'Temple Béthel';
    const String role = 'Fidèle chrétien';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 24,
              ),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Étape 4/4',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        'Validation',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // BARRE DE PROGRESSION
                    Row(
                      children: [
                        _progressItem(),
                        _space(),
                        _progressItem(),
                        _space(),
                        _progressItem(),
                        _space(),
                        _progressItem(),
                      ],
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Résumé',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // CARTE RESUME
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),
                      child: Column(
                        children: [
                          _buildRow(
                            'Nom',
                            fullName,
                          ),
                          const SizedBox(height: 18),
                          _buildRow(
                            'Téléphone',
                            phone,
                          ),
                          const SizedBox(height: 18),
                          _buildRow(
                            'Email',
                            email,
                          ),
                          const SizedBox(height: 18),
                          _buildRow(
                            'Église',
                            church,
                          ),
                          const SizedBox(height: 18),
                          _buildRow(
                            'Rôle',
                            role,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // INFORMATION
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),
                      child: const Text(
                        "Votre demande sera validée par l'administrateur général. Vous recevrez une notification dès l'activation de votre compte.",
                        style: TextStyle(
                          fontSize: 17,
                          height: 1.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 50),

                    CustomButton(
                      text: 'Confirmer',
                      onPressed: () async {
                        // Sauvegarder le rôle et l'église
                        await _saveUserRole(context, role, church);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Compte créé avec succès.',
                            ),
                          ),
                        );
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/login',
                          (route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(
    String title,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.black54,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _progressItem() {
    return Expanded(
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _space() {
    return const SizedBox(width: 8);
  }
}
