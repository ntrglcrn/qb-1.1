
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

/// Very simple import helper. For now we support .txt. 
/// EPUB support will be added in the next step.
class ImportService {
  static Future<File?> pickAndCopyTxt() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['txt'], // epub coming soon
    );
    if (res == null || res.files.single.path == null) return null;
    final src = File(res.files.single.path!);
    final dir = await getApplicationDocumentsDirectory();
    final dest = File('${dir.path}/${res.files.single.name}');
    return src.copy(dest.path);
  }
}
