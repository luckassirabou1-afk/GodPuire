import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class AnnouncementScreen extends StatelessWidget {
  const AnnouncementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final announcements = [
      _AnnouncementItem(
        'Culte de réveil',
        'Le culte de réveil aura lieu vendredi à 19h00 au temple principal.',
        'Aujourd’hui',
      ),
      _AnnouncementItem(
        'Campagne de solidarité',
        'Une collecte est ouverte pour soutenir les familles vulnérables de la paroisse.',
        'Hier',
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Annonces'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final item = announcements[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.campaign_outlined,
                          color: AppColors.secondary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(item.message,
                      style:
                          const TextStyle(color: Colors.black54, height: 1.5)),
                  const SizedBox(height: 12),
                  Text(item.date,
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AnnouncementItem {
  final String title;
  final String message;
  final String date;

  const _AnnouncementItem(this.title, this.message, this.date);
}
