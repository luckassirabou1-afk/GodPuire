class Announcement {
  final String id;
  final String churchId;
  final String title;
  final String content;
  final String authorId;
  final DateTime createdAt;
  final bool isActive;

  Announcement({
    required this.id,
    required this.churchId,
    required this.title,
    required this.content,
    required this.authorId,
    required this.createdAt,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'churchId': churchId,
      'title': title,
      'content': content,
      'authorId': authorId,
      'createdAt': createdAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  factory Announcement.fromMap(Map<String, dynamic> map) {
    return Announcement(
      id: map['id'],
      churchId: map['churchId'],
      title: map['title'],
      content: map['content'],
      authorId: map['authorId'],
      createdAt: DateTime.parse(map['createdAt']),
      isActive: map['isActive'] ?? true,
    );
  }
}
