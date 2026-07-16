/// Annonce de contribution publiée par un diacre, lue par les fidèles
/// de la même église.
class AnnouncementModel {
  final String id;
  final String title;
  final String content;
  final String authorName;
  final DateTime publishedAt;

  const AnnouncementModel({
    required this.id,
    required this.title,
    required this.content,
    required this.authorName,
    required this.publishedAt,
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      authorName: json['author_name'] as String? ?? 'Diacre',
      publishedAt: DateTime.parse(json['published_at'] as String),
    );
  }
}
