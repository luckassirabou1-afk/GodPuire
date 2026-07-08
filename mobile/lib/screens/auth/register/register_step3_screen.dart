import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/common/custom_button.dart';

class RegisterStep3Screen extends StatefulWidget {
  const RegisterStep3Screen({super.key});

  @override
  State<RegisterStep3Screen> createState() => _RegisterStep3ScreenState();
}

class _RegisterStep3ScreenState extends State<RegisterStep3Screen> {
  String selectedRole = 'Fidèle chrétien';

  // SIMULATION: Rôles occupés par église
  // TODO: Remplacer par une requête Firebase/API
  final Map<String, List<String>> occupiedRolesByChurch = {
    'Temple Béthel': ['Pasteur', 'Trésorier'],
    'Temple Salem': ['Pasteur'],
    'Temple Eben-Ezer': [],
  };

  // Rôles disponibles (non limités)
  final List<String> unlimitedRoles = ['Fidèle chrétien', 'Diacre'];

  // Rôles limités (1 seul par église)
  final List<String> limitedRoles = ['Pasteur', 'Trésorier'];

  final bool pastorOccupied = false;
  final bool treasurerOccupied = false;
  final bool deaconOccupied = false;

  // TODO: Récupérer l'église sélectionnée du Step 2
  String selectedChurch = 'Temple Béthel';

  bool isRoleOccupied(String role) {
    return occupiedRolesByChurch[selectedChurch]?.contains(role) ?? false;
  }

  bool isRoleLimited(String role) {
    return limitedRoles.contains(role);
  }

  Widget buildRoleTile({
    required String title,
    required String emoji,
    required bool occupied,
  }) {
    return RadioListTile<String>(
      value: title,
      groupValue: selectedRole,
      onChanged: occupied
          ? null
          : (value) {
              setState(() {
                selectedRole = value!;
              });
            },
      title: Row(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 22),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              color: occupied ? Colors.grey : AppColors.primary,
            ),
          ),
        ],
      ),
      secondary: occupied
          ? const Text(
              'OCCUPÉ',
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            )
          : null,
      activeColor: AppColors.primary,
    );
  }

  void continueRegistration() {
    Navigator.pushNamed(context, '/register-step4');
  }

  @override
  Widget build(BuildContext context) {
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
                    onPressed: () {
                      Navigator.pop(context);
                    },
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
                        'Étape 3/4',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        'Choix du rôle',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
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
                        _progressItem(true),
                        _space(),
                        _progressItem(true),
                        _space(),
                        _progressItem(true),
                        _space(),
                        _progressItem(false),
                      ],
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Je suis :',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text.rich(
                      TextSpan(
                        text: 'Église : ',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                        children: [
                          TextSpan(
                            text: 'Temple Béthel',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: Colors.grey.shade300,
                        ),
                      ),
                      child: Column(
                        children: [
                          buildRoleTile(
                            title: 'Fidèle chrétien',
                            emoji: '🙏',
                            occupied: isRoleOccupied('Fidèle chrétien'),
                          ),
                          const Divider(height: 1),
                          buildRoleTile(
                            title: 'Trésorier',
                            emoji: '💰',
                            occupied: isRoleOccupied('Trésorier'),
                          ),
                          const Divider(height: 1),
                          buildRoleTile(
                            title: 'Diacre',
                            emoji: '📢',
                            occupied: isRoleOccupied('Diacre'),
                          ),
                          const Divider(height: 1),
                          buildRoleTile(
                            title: 'Pasteur',
                            emoji: '👨‍⚖️',
                            occupied: isRoleOccupied('Pasteur'),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Un seul Pasteur, Diacre et Trésorier par église locale. Les rôles déjà occupés sont désactivés.',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 40),

                    CustomButton(
                      text: 'Continuer',
                      onPressed: continueRegistration,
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

  Widget _progressItem(bool active) {
    return Expanded(
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: active ? AppColors.secondary : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _space() {
    return const SizedBox(width: 8);
  }
}
