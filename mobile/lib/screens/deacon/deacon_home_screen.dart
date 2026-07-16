import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/announcement_provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/announcement_card.dart';
import '../../widgets/app_logo.dart';
import 'create_announcements_screen.dart';
import 'manage_announcements_screen.dart';

class DeaconHomeScreen extends ConsumerWidget {
  const DeaconHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    final myAnnouncementsAsync = ref.watch(myAnnouncementsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const AppLogo(iconSize: 32, showWordmark: false),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(myAnnouncementsProvider.future),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Bonjour ${user?.fullName.split(' ').first ?? ''} 👋',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(user?.churchName ?? '',
                style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 20),
            InkWell(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const CreateAnnouncementScreen())),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.brandGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.campaign, color: Colors.white, size: 30),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'Publier une annonce',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios,
                        color: Colors.white, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Mes annonces',
                    style:
                        TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                TextButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const ManageAnnouncementsScreen())),
                  child: const Text('Gérer'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            myAnnouncementsAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, _) => const Text(
                  'Impossible de charger tes annonces.',
                  style: TextStyle(color: Colors.redAccent)),
              data: (announcements) {
                if (announcements.isEmpty) {
                  return const Text("Tu n'as encore publié aucune annonce.",
                      style: TextStyle(color: AppColors.textSecondary));
                }
                return Column(
                  children: announcements
                      .take(3)
                      .map((a) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: AnnouncementCard(announcement: a),
                          ))
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
