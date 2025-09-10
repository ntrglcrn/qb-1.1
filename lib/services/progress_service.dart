
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService with ChangeNotifier {
  final Map<String, double> _progress = {}; // id -> 0..1

  double get(String bookId) => _progress[bookId] ?? 0.0;

  Future<void> set(String bookId, double value) async {
    _progress[bookId] = value.clamp(0.0, 1.0);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('progress', jsonEncode(_progress));
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final str = prefs.getString('progress');
    if (str != null) {
      final Map map = jsonDecode(str);
      _progress
        ..clear()
        ..addAll(map.map((k, v) => MapEntry(k.toString(), (v as num).toDouble())));
      notifyListeners();
    }
  }
}
