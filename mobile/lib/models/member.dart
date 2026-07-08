class Member {
  final String id;
  final String userId;
  final String churchId;
  final String fullName;
  final String role;
  final bool isApproved;
  final bool isActive;
  final DateTime joinedAt;

  Member({
    required this.id,
    required this.userId,
    required this.churchId,
    required this.fullName,
    required this.role,
    required this.isApproved,
    required this.isActive,
    required this.joinedAt,
  });

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      churchId: map['churchId'] ?? '',
      fullName: map['fullName'] ?? '',
      role: map['role'] ?? '',
      isApproved: map['isApproved'] ?? false,
      isActive: map['isActive'] ?? true,
      joinedAt: DateTime.parse(map['joinedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'churchId': churchId,
      'fullName': fullName,
      'role': role,
      'isApproved': isApproved,
      'isActive': isActive,
      'joinedAt': joinedAt.toIso8601String(),
    };
  }
}
