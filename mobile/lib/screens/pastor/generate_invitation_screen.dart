import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../models/user_model.dart';
import '../../providers/pastor_provider.dart';
import '../../theme/app_colors.dart';

class GenerateInvitationScreen extends ConsumerStatefulWidget {
  const GenerateInvitationScreen({super.key});

  @override
  ConsumerState<GenerateInvitationScreen> createState() =>
      _GenerateInvitationScreenState();
}

class _GenerateInvitationScreenState
    extends ConsumerState<GenerateInvitationScreen> {
  UserRole _selectedRole = UserRole.treasurer;

  Future<void> _generate() async {
    final code = await ref
        .read(invitationProvider.notifier)
        .generate(role: _selectedRole);
    if (!mounted || code == null) {
      final error = ref.read(invitationProvider).error;
      if (error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final invitationState = ref.watch(invitationProvider);
    final isLoading = invitationState.isLoading;
    final generatedCode = invitationState.value;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text("Inviter quelqu'un")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Quel rôle veux-tu attribuer ?',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _RoleTile(
                      emoji: '💰',
                      label: 'Trésorier',
                      isSelected: _selectedRole == UserRole.treasurer,
                      onTap: () =>
                          setState(() => _selectedRole = UserRole.treasurer),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _RoleTile(
                      emoji: '📢',
                      label: 'Diacre',
                      isSelected: _selectedRole == UserRole.deacon,
                      onTap: () =>
                          setState(() => _selectedRole = UserRole.deacon),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: isLoading ? null : _generate,
                child: isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.4, color: Colors.white),
                      )
                    : const Text('Générer un code'),
              ),
              if (generatedCode != null) ...[
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.brandGreen, width: 1.4),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Code pour ${_selectedRole.label}',
                        style: const TextStyle(
                            color: AppColors.textSecondary, fontSize: 13),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        generatedCode,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2,
                          color: AppColors.brandGreen,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.copy, size: 18),
                              label: const Text('Copier'),
                              onPressed: () async {
                                await Clipboard.setData(
                                    ClipboardData(text: generatedCode));
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Code copié')));
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.share, size: 18),
                              label: const Text('Partager'),
                              onPressed: () {
                                Share.share(
                                  'Voici ton code d\'invitation GodPuire (${_selectedRole.label}) : $generatedCode',
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleTile extends StatelessWidget {
  final String emoji;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleTile({
    required this.emoji,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.brandGreen : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isSelected ? AppColors.brandGreen : Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 26)),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
