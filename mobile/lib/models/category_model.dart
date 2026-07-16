/// Catégorie de don, définie par l'église (dîme, offrande, construction...).
/// Le taux de commission dépend du type, mais c'est le backend qui
/// applique la règle réelle (0% dîme / 1% don standard / 2.5% initiative
/// de l'église) — le mobile ne fait qu'afficher le libellé.
class DonationCategoryModel {
  final String id;
  final String name;
  final bool isTithe; // true = dîme (affichée en priorité, 0% commission)

  const DonationCategoryModel({
    required this.id,
    required this.name,
    this.isTithe = false,
  });

  factory DonationCategoryModel.fromJson(Map<String, dynamic> json) {
    return DonationCategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      isTithe: json['is_tithe'] as bool? ?? false,
    );
  }
}
