/// Représente une église, telle qu'affichée dans la liste publique
/// lors de l'inscription d'un fidèle.
class ChurchModel {
  final String id;
  final String name;
  final String? city;
  final String? logoUrl;

  const ChurchModel({
    required this.id,
    required this.name,
    this.city,
    this.logoUrl,
  });

  factory ChurchModel.fromJson(Map<String, dynamic> json) {
    return ChurchModel(
      id: json['id'] as String,
      name: json['name'] as String,
      city: json['city'] as String?,
      logoUrl: json['logo_url'] as String?,
    );
  }
}
