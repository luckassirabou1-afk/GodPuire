import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/church_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/church_provider.dart';
import '../../theme/app_colors.dart';

class RegisterDonorScreen extends ConsumerStatefulWidget {
  const RegisterDonorScreen({super.key});

  @override
  ConsumerState<RegisterDonorScreen> createState() =>
      _RegisterDonorScreenState();
}

class _RegisterDonorScreenState extends ConsumerState<RegisterDonorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  ChurchModel? _selectedChurch;

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedChurch == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Sélectionne ton église'),
            backgroundColor: Colors.redAccent),
      );
      return;
    }
    FocusScope.of(context).unfocus();

    final success = await ref.read(authProvider.notifier).registerDonor(
          fullName: _fullNameController.text.trim(),
          phone: _phoneController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          churchId: _selectedChurch!.id,
        );

    if (success && mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(next.errorMessage!),
              backgroundColor: Colors.redAccent),
        );
      }
    });

    final isLoading = ref.watch(authProvider).isLoading;
    final churchesAsync = ref.watch(churchListProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Compte fidèle')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),
                const Text('Nom complet',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _fullNameController,
                  decoration: const InputDecoration(hintText: 'Ex: Awa Traoré'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Nom requis' : null,
                ),
                const SizedBox(height: 20),
                const Text('Téléphone',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration:
                      const InputDecoration(hintText: 'Ex: 70 00 00 00'),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Téléphone requis'
                      : null,
                ),
                const SizedBox(height: 20),
                const Text('Email',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration:
                      const InputDecoration(hintText: 'toi@exemple.com'),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Email requis';
                    if (!v.contains('@')) return 'Email invalide';
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                const Text('Mot de passe',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(hintText: '••••••••'),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Mot de passe requis';
                    if (v.length < 6) return '6 caractères minimum';
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                const Text('Ton église',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                churchesAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (err, _) => Text(
                    'Impossible de charger la liste des églises.',
                    style: const TextStyle(color: Colors.redAccent),
                  ),
                  data: (churches) => DropdownButtonFormField<ChurchModel>(
                    value: _selectedChurch,
                    isExpanded: true,
                    hint: const Text('Sélectionner mon église'),
                    items: churches
                        .map((c) => DropdownMenuItem(
                              value: c,
                              child: Text(c.city != null
                                  ? '${c.name} — ${c.city}'
                                  : c.name),
                            ))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _selectedChurch = value),
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: isLoading ? null : _submit,
                  child: isLoading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2.4, color: Colors.white),
                        )
                      : const Text('Créer mon compte'),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
