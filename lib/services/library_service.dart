import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/book.dart';

class LibraryService with ChangeNotifier {
  final List<Book> _all = [];
  List<Book> get all => List.unmodifiable(_all);

  Future<void> load() async {
    try {
      final jsonStr = await rootBundle.loadString('assets/data/books.json');
      final List list = json.decode(jsonStr);
      _all
        ..clear()
        ..addAll(list.map((e) => Book.fromJson(e)));
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load books: $e');
    }
  }

  Book? byId(String id) {
    try {
      return _all.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }
}
