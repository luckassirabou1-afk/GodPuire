/// Rôles possibles côté mobile (super_admin n'existe que sur web_admin).
enum UserRole { donor, pastor, treasurer, deacon }

extension UserRoleX on UserRole {
  static UserRole fromString(String value) {
    switch (value) {
      case 'pastor':
        return UserRole.pastor;
      case 'treasurer':
        return UserRole.treasurer;
      case 'deacon':
        return UserRole.deacon;
      case 'donor':
      default:
        return UserRole.donor;
    }
  }

  String get value {
    switch (this) {
      case UserRole.pastor:
        return 'pastor';
      case UserRole.treasurer:
        return 'treasurer';
      case UserRole.deacon:
        return 'deacon';
      case UserRole.donor:
        return 'donor';
    }
  }

  /// Libellé lisible en français, utilisé dans l'UI.
  String get label {
    switch (this) {
      case UserRole.pastor:
        return 'Pasteur';
      case UserRole.treasurer:
        return 'Trésorier';
      case UserRole.deacon:
        return 'Diacre';
      case UserRole.donor:
        return 'Fidèle';
    }
  }
}

/// Représente l'utilisateur connecté (fidèle, pasteur, trésorier ou diacre).
class UserModel {
  final String id;
  final String fullName;
  final String? email;
  final String? phone;
  final UserRole role;
  final String churchId;
  final String? churchName;

  const UserModel({
    required this.id,
    required this.fullName,
    this.email,
    this.phone,
    required this.role,
    required this.churchId,
    this.churchName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      role: UserRoleX.fromString(json['role'] as String),
      churchId: json['church_id'] as String,
      churchName: json['church_name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'role': role.value,
      'church_id': churchId,
      'church_name': churchName,
    };
  }
}
