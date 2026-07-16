import 'package:dio/dio.dart';
import '../config/env.dart';
import 'firebase_auth_service.dart';

/// Exception métier levée pour toute erreur API, avec un message
/// déjà prêt à afficher à l'utilisateur.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Client HTTP unique de l'application. Toutes les requêtes vers le
/// backend GodPuire passent par ici — jamais d'appel direct à LigdiCash
/// ou à un service tiers depuis le mobile.
class ApiClient {
  final Dio _dio;
  final FirebaseAuthService _authService;

  ApiClient(this._authService)
      : _dio = Dio(BaseOptions(
          baseUrl: Env.apiBaseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 20),
        )) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _authService.getIdToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) async {
    try {
      final res = await _dio.get(path, queryParameters: query);
      return res.data;
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }

  Future<dynamic> post(String path, {Map<String, dynamic>? data}) async {
    try {
      final res = await _dio.post(path, data: data);
      return res.data;
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }

  Future<dynamic> patch(String path, {Map<String, dynamic>? data}) async {
    try {
      final res = await _dio.patch(path, data: data);
      return res.data;
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }

  Future<dynamic> delete(String path) async {
    try {
      final res = await _dio.delete(path);
      return res.data;
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }

  /// Télécharge un fichier binaire (reçu PDF, rapport Excel/PDF) vers un
  /// chemin local. Utilisé par file_download_service.dart.
  Future<void> download(String path, String savePath,
      {Map<String, dynamic>? query}) async {
    try {
      await _dio.download(path, savePath, queryParameters: query);
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }

  ApiException _mapError(DioException e) {
    final status = e.response?.statusCode;
    final backendMessage = e.response?.data is Map
        ? (e.response?.data['message'] as String?)
        : null;

    if (status == 401)
      return ApiException('Session expirée, reconnecte-toi.',
          statusCode: status);
    if (status == 403)
      return ApiException("Tu n'as pas accès à cette action.",
          statusCode: status);
    if (status == 404)
      return ApiException('Ressource introuvable.', statusCode: status);
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return ApiException('Vérifiez votre connexion internet.',
          statusCode: status);
    }
    return ApiException(backendMessage ?? 'Une erreur est survenue. Réessayez.',
        statusCode: status);
  }
}
