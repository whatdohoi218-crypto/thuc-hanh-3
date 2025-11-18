import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';

class BooksProvider extends ChangeNotifier {
  List<Book> books = [];
  final ApiService _api = ApiService();

  bool loading = false;

  Future<void> loadBooks() async {
    loading = true;
    notifyListeners();
    books = await _api.fetchBooks();
    loading = false;
    notifyListeners();
  }
}
