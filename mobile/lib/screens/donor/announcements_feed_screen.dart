import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/announcement_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/announcement_card.dart';

class AnnouncementsFeedScreen extends ConsumerWidget {
  const AnnouncementsFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final announcementsAsync = ref.watch(announcementsFeedProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Annonces')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(announcementsFeedProvider.future),
        child: announcementsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => ListView(
            children: const [
              SizedBox(height: 120),
              Center(
                child: Text(
                  'Impossible de charger les annonces.',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ],
          ),
          data: (announcements) {
            if (announcements.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Text(
                      "Aucune annonce pour l'instant.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ],
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: announcements.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  AnnouncementCard(announcement: announcements[index]),
            );
          },
        ),
      ),
    );
  }
}
