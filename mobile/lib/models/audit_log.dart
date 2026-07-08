class AuditLog {
  final String id;
  final String userId;
  final String action;
  final String description;
  final DateTime createdAt;

  AuditLog({
    required this.id,
    required this.userId,
    required this.action,
    required this.description,
    required this.createdAt,
  });
}
