import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../models/book.dart';
import '../models/user_book.dart';
import 'user_book_service.dart';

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

  /// Импортировать книгу и добавить в библиотеку пользователя
  static Future<UserBook?> importBook() async {
    final file = await pickAndCopyTxt();
    if (file == null) return null;

    // Создаем Book из файла
    final book = Book(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _getFileNameWithoutExtension(file.path),
      author: 'Неизвестный автор',
      description: 'Импортированная книга',
      tags: ['импорт'],
      cover: '', // Пока без обложки
      source: 'file',
      path: file.path,
    );

    // Создаем UserBook
    final userBook = UserBook.fromBook(book);

    // Добавляем в библиотеку
    await UserBookService.addUserBook(userBook);

    return userBook;
  }

  static String _getFileNameWithoutExtension(String path) {
    final fileName = path.split('/').last;
    final lastDotIndex = fileName.lastIndexOf('.');
    if (lastDotIndex == -1) return fileName;
    return fileName.substring(0, lastDotIndex);
  }
}
