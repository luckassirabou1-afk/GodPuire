class Church {
  final String id;
  final String name;
  final String denomination;
  final String country;
  final String region;
  final String city;
  final String address;

  final String pastorId;

  final String? logoUrl;
  final String? description;

  final bool isActive;

  final DateTime createdAt;
  final DateTime updatedAt;

  Church({
    required this.id,
    required this.name,
    required this.denomination,
    required this.country,
    required this.region,
    required this.city,
    required this.address,
    required this.pastorId,
    this.logoUrl,
    this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Church.fromMap(Map<String, dynamic> map) {
    return Church(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      denomination: map['denomination'] ?? '',
      country: map['country'] ?? '',
      region: map['region'] ?? '',
      city: map['city'] ?? '',
      address: map['address'] ?? '',
      pastorId: map['pastorId'] ?? '',
      logoUrl: map['logoUrl'],
      description: map['description'],
      isActive: map['isActive'] ?? true,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'denomination': denomination,
      'country': country,
      'region': region,
      'city': city,
      'address': address,
      'pastorId': pastorId,
      'logoUrl': logoUrl,
      'description': description,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
