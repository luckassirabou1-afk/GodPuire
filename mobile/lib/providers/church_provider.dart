import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/church_model.dart';
import 'auth_provider.dart';

/// Liste publique des églises, affichée dans register_donor_screen.dart
/// pour que le fidèle choisisse la sienne.
final churchListProvider = FutureProvider<List<ChurchModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final data = await api.get('/churches/public') as List<dynamic>;
  return data
      .map((json) => ChurchModel.fromJson(json as Map<String, dynamic>))
      .toList();
});
