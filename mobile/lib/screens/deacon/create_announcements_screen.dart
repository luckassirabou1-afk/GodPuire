import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/announcement_model.dart';
import '../../providers/announcement_provider.dart';
import '../../theme/app_colors.dart';

class CreateAnnouncementScreen extends ConsumerStatefulWidget {
  /// Si renseigné, l'écran passe en mode édition de cette annonce existante.
  final AnnouncementModel? existing;

  const CreateAnnouncementScreen({super.key, this.existing});

  @override
  ConsumerState<CreateAnnouncementScreen> createState() =>
      _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState
    extends ConsumerState<CreateAnnouncementScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _titleController =
      TextEditingController(text: widget.existing?.title ?? '');
  late final _contentController =
      TextEditingController(text: widget.existing?.content ?? '');

  bool get _isEditing => widget.existing != null;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final notifier = ref.read(announcementSubmissionProvider.notifier);
    final success = _isEditing
        ? await notifier.update(
            id: widget.existing!.id,
            title: _titleController.text.trim(),
            content: _contentController.text.trim(),
          )
        : await notifier.create(
            title: _titleController.text.trim(),
            content: _contentController.text.trim(),
          );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                _isEditing ? 'Annonce mise à jour ✅' : 'Annonce publiée ✅')),
      );
      Navigator.of(context).pop();
    } else {
      final error = ref.read(announcementSubmissionProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(error?.toString() ?? 'Une erreur est survenue.'),
            backgroundColor: Colors.redAccent),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref.watch(announcementSubmissionProvider).isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
          title: Text(_isEditing ? 'Modifier l\'annonce' : 'Nouvelle annonce')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Titre',
                    style:
                        TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                      hintText: 'Ex: Collecte spéciale — toiture du temple'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Titre requis' : null,
                ),
                const SizedBox(height: 22),
                const Text('Message',
                    style:
                        TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _contentController,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    hintText:
                        'Explique le contexte, l\'objectif de la contribution...',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Message requis' : null,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: isSubmitting ? null : _submit,
                  child: isSubmitting
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2.4, color: Colors.white),
                        )
                      : Text(_isEditing
                          ? 'Enregistrer les modifications'
                          : 'Publier l\'annonce'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
