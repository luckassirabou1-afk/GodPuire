class Category {
  final String id;
  final String name;
  final String description;

  /// Pourcentage de commission GodPuiré
  /// Exemple :
  /// Dîme = 0
  /// Offrande = 1
  final double platformFeePercent;

  final bool isActive;

  Category({
    required this.id,
    required this.name,
    required this.description,
    required this.platformFeePercent,
    required this.isActive,
  });

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      platformFeePercent: (map['platformFeePercent'] ?? 0).toDouble(),
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'platformFeePercent': platformFeePercent,
      'isActive': isActive,
    };
  }
}
