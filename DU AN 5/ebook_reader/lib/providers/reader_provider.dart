import 'dart:async';
import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/reader_settings.dart';
import '../services/db_helper.dart';
import 'package:flutter/services.dart' show rootBundle;

class ReaderProvider extends ChangeNotifier {
  final DBHelper _db = DBHelper();

  ReaderSettings _settings = ReaderSettings(darkMode: false, fontSize: 18.0);
  ReaderSettings get settings => _settings;

  List<String> _pages = [];
  List<String> get pages => _pages;

  int _currentPage = 0;
  int get currentPage => _currentPage;

  Book? _book;
  Book? get book => _book;

  bool loadingBook = false; // <-- để show indicator

  Future<void> loadSettings() async {
    _settings = await _db.getSettings();
    notifyListeners();
  }

  Future<void> saveSettings() async {
    await _db.saveSettings(_settings);
  }

  void toggleDarkMode() {
    _settings.darkMode = !_settings.darkMode;
    saveSettings();
    notifyListeners();
  }

  void setFontSize(double size) {
    _settings.fontSize = size;
    saveSettings();
    notifyListeners();
  }

  Future<void> openBook(Book b) async {
    _book = b;
    loadingBook = true;
    notifyListeners();

    _pages = await _loadBookToPages(b.assetPath);
    _currentPage = await _db.getLastPage(b.id);
    if (_currentPage >= _pages.length) _currentPage = 0;

    loadingBook = false;
    notifyListeners();
  }

  Future<List<String>> _loadBookToPages(String assetPath, {int charsPerPage = 800}) async {
    try {
      final raw = await rootBundle.loadString(assetPath);
      print("Loaded ${raw.length} chars from $assetPath"); // debug
      List<String> pages = [];
      for (int i = 0; i < raw.length; i += charsPerPage) {
        pages.add(raw.substring(i, (i + charsPerPage) > raw.length ? raw.length : i + charsPerPage));
      }
      return pages;
    } catch (e) {
      print("Error loading asset: $e");
      return ['Không thể load nội dung sách. Kiểm tra assets: $assetPath'];
    }
  }

  void goToPage(int p) {
    if (_pages.isEmpty) return;
    if (p < 0) p = 0;
    if (p >= _pages.length) p = _pages.length - 1;
    _currentPage = p;
    if (_book != null) _db.saveLastPage(_book!.id, _currentPage);
    notifyListeners();
  }

  void nextPage() => goToPage(_currentPage + 1);
  void prevPage() => goToPage(_currentPage - 1);
}
