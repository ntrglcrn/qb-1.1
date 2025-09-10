import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_book.dart';

class UserBookService {
  static const String _userBooksKey = 'user_books';
  static const String _currentBookKey = 'current_book';

  // Получить все книги пользователя
  static Future<List<UserBook>> getUserBooks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? userBooksJson = prefs.getString(_userBooksKey);

    if (userBooksJson == null) return [];

    final List<dynamic> userBooksList = json.decode(userBooksJson);
    return userBooksList
        .map((json) => UserBook.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Добавить книгу в библиотеку
  static Future<void> addUserBook(UserBook userBook) async {
    final List<UserBook> userBooks = await getUserBooks();

    // Проверяем, не добавлена ли уже эта книга
    if (userBooks.any((book) => book.book.id == userBook.book.id)) {
      return;
    }

    userBooks.add(userBook);
    await _saveUserBooks(userBooks);
  }

  // Удалить книгу из библиотеки
  static Future<void> removeUserBook(String userBookId) async {
    final List<UserBook> userBooks = await getUserBooks();
    userBooks.removeWhere((book) => book.id == userBookId);
    await _saveUserBooks(userBooks);
  }

  // Обновить прогресс чтения
  static Future<void> updateProgress(
    String userBookId,
    int position,
    double progress,
  ) async {
    final List<UserBook> userBooks = await getUserBooks();
    final index = userBooks.indexWhere((book) => book.id == userBookId);

    if (index != -1) {
      userBooks[index] = userBooks[index].copyWith(
        currentPosition: position,
        progress: progress,
        lastReadAt: DateTime.now(),
      );
      await _saveUserBooks(userBooks);
    }
  }

  // Добавить закладку
  static Future<void> addBookmark(String userBookId, String bookmark) async {
    final List<UserBook> userBooks = await getUserBooks();
    final index = userBooks.indexWhere((book) => book.id == userBookId);

    if (index != -1) {
      final bookmarks = List<String>.from(userBooks[index].bookmarks);
      if (!bookmarks.contains(bookmark)) {
        bookmarks.add(bookmark);
        userBooks[index] = userBooks[index].copyWith(bookmarks: bookmarks);
        await _saveUserBooks(userBooks);
      }
    }
  }

  // Удалить закладку
  static Future<void> removeBookmark(String userBookId, String bookmark) async {
    final List<UserBook> userBooks = await getUserBooks();
    final index = userBooks.indexWhere((book) => book.id == userBookId);

    if (index != -1) {
      final bookmarks = List<String>.from(userBooks[index].bookmarks);
      bookmarks.remove(bookmark);
      userBooks[index] = userBooks[index].copyWith(bookmarks: bookmarks);
      await _saveUserBooks(userBooks);
    }
  }

  // Получить текущую книгу
  static Future<UserBook?> getCurrentBook() async {
    final prefs = await SharedPreferences.getInstance();
    final String? currentBookJson = prefs.getString(_currentBookKey);

    if (currentBookJson == null) return null;

    final Map<String, dynamic> bookJson = json.decode(currentBookJson);
    return UserBook.fromJson(bookJson);
  }

  // Установить текущую книгу
  static Future<void> setCurrentBook(UserBook userBook) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentBookKey, json.encode(userBook.toJson()));
  }

  // Очистить текущую книгу
  static Future<void> clearCurrentBook() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentBookKey);
  }

  // Сохранение списка книг
  static Future<void> _saveUserBooks(List<UserBook> userBooks) async {
    final prefs = await SharedPreferences.getInstance();
    final String userBooksJson = json.encode(
      userBooks.map((book) => book.toJson()).toList(),
    );
    await prefs.setString(_userBooksKey, userBooksJson);
  }

  // Получить книгу по ID
  static Future<UserBook?> getUserBookById(String userBookId) async {
    final List<UserBook> userBooks = await getUserBooks();
    try {
      return userBooks.firstWhere((book) => book.id == userBookId);
    } catch (e) {
      return null;
    }
  }

  // Получить книгу по ID оригинальной книги
  static Future<UserBook?> getUserBookByBookId(String bookId) async {
    final List<UserBook> userBooks = await getUserBooks();
    try {
      return userBooks.firstWhere((book) => book.book.id == bookId);
    } catch (e) {
      return null;
    }
  }
}
