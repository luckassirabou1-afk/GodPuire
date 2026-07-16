import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/announcement_model.dart';
import '../services/api_client.dart';
import 'auth_provider.dart';

/// Annonces publiées par le/les diacre(s) de l'église du fidèle connecté,
/// des plus récentes aux plus anciennes.
final announcementsFeedProvider =
    FutureProvider<List<AnnouncementModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final churchId = ref.watch(authProvider).user?.churchId;
  final data = await api.get('/announcements', query: {'church_id': churchId})
      as List<dynamic>;
  return data
      .map((j) => AnnouncementModel.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Annonces publiées par le diacre connecté uniquement (pour qu'il puisse
/// les modifier ou les supprimer).
final myAnnouncementsProvider =
    FutureProvider<List<AnnouncementModel>>((ref) async {
  final api = ref.read(apiClientProvider);
  final data = await api.get('/announcements/mine') as List<dynamic>;
  return data
      .map((j) => AnnouncementModel.fromJson(j as Map<String, dynamic>))
      .toList();
});

/// Gère la création, la modification et la suppression d'une annonce
/// par le diacre.
class AnnouncementSubmissionNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  AnnouncementSubmissionNotifier(this._ref)
      : super(const AsyncValue.data(null));

  Future<bool> create({required String title, required String content}) async {
    state = const AsyncValue.loading();
    try {
      final api = _ref.read(apiClientProvider);
      await api
          .post('/announcements', data: {'title': title, 'content': content});
      state = const AsyncValue.data(null);
      _ref.invalidate(myAnnouncementsProvider);
      _ref.invalidate(announcementsFeedProvider);
      return true;
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<bool> update(
      {required String id,
      required String title,
      required String content}) async {
    state = const AsyncValue.loading();
    try {
      final api = _ref.read(apiClientProvider);
      await api.patch('/announcements/$id',
          data: {'title': title, 'content': content});
      state = const AsyncValue.data(null);
      _ref.invalidate(myAnnouncementsProvider);
      _ref.invalidate(announcementsFeedProvider);
      return true;
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<bool> delete(String id) async {
    state = const AsyncValue.loading();
    try {
      final api = _ref.read(apiClientProvider);
      await api.delete('/announcements/$id');
      state = const AsyncValue.data(null);
      _ref.invalidate(myAnnouncementsProvider);
      _ref.invalidate(announcementsFeedProvider);
      return true;
    } on ApiException catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}

final announcementSubmissionProvider =
    StateNotifierProvider<AnnouncementSubmissionNotifier, AsyncValue<void>>(
        (ref) {
  return AnnouncementSubmissionNotifier(ref);
});
