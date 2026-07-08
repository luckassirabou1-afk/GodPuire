class AppUser {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final String churchId;

  AppUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.churchId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'role': role,
      'churchId': churchId,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'],
      fullName: map['fullName'],
      email: map['email'],
      role: map['role'],
      churchId: map['churchId'],
    );
  }
}
