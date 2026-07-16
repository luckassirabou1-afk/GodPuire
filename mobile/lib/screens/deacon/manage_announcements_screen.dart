import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/announcement_model.dart';
import '../../providers/announcement_provider.dart';
import '../../theme/app_colors.dart';
import 'create_announcements_screen.dart';

class ManageAnnouncementsScreen extends ConsumerWidget {
  const ManageAnnouncementsScreen({super.key});

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref,
      AnnouncementModel announcement) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Supprimer cette annonce ?'),
        content: Text(announcement.title),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Annuler')),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Supprimer',
                style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final success = await ref
        .read(announcementSubmissionProvider.notifier)
        .delete(announcement.id);
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success ? 'Annonce supprimée' : 'Suppression impossible'),
        backgroundColor: success ? null : Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myAnnouncementsAsync = ref.watch(myAnnouncementsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Mes annonces')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.brandGreen,
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const CreateAnnouncementScreen())),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(myAnnouncementsProvider.future),
        child: myAnnouncementsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => ListView(
            children: const [
              SizedBox(height: 120),
              Center(
                child: Text('Impossible de charger tes annonces.',
                    style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
          data: (announcements) {
            if (announcements.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Text("Tu n'as encore publié aucune annonce.",
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ],
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 90),
              itemCount: announcements.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final announcement = announcements[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(announcement.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 15)),
                      const SizedBox(height: 6),
                      Text(
                        announcement.content,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.edit, size: 16),
                              label: const Text('Modifier'),
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => CreateAnnouncementScreen(
                                      existing: announcement),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.delete_outline,
                                  size: 16, color: Colors.redAccent),
                              label: const Text('Supprimer',
                                  style: TextStyle(color: Colors.redAccent)),
                              style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                      color: Colors.redAccent)),
                              onPressed: () =>
                                  _confirmDelete(context, ref, announcement),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
