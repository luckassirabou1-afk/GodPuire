enum RequestedRole { deacon, treasurer, pastor }

enum RequestStatus { pending, approved, rejected }

class RoleRequest {
  final String id;
  final String userId;
  final String churchId;
  final RequestedRole requestedRole;
  final RequestStatus status;
  final DateTime createdAt;

  RoleRequest({
    required this.id,
    required this.userId,
    required this.churchId,
    required this.requestedRole,
    required this.status,
    required this.createdAt,
  });
}
