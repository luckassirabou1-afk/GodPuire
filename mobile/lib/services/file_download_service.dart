import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'api_client.dart';

/// Télécharge un fichier généré par le backend (reçu PDF, rapport
/// PDF/XLSX) puis l'ouvre avec l'application par défaut du téléphone.
/// Le mobile ne génère jamais lui-même ces fichiers.
class FileDownloadService {
  final ApiClient _api;

  FileDownloadService(this._api);

  /// [path] : endpoint backend (ex: "/receipts/abc123/download").
  /// [fileName] : nom local du fichier (ex: "recu_abc123.pdf").
  Future<String> downloadAndOpen({
    required String path,
    required String fileName,
    Map<String, dynamic>? query,
  }) async {
    final dir = await getApplicationDocumentsDirectory();
    final savePath = '${dir.path}/$fileName';

    await _api.download(path, savePath, query: query);
    await OpenFilex.open(savePath);
    return savePath;
  }
}
