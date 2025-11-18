import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class ApiService {
  // Thay URL bằng API thật nếu bạn có
  static const String baseUrl = 'https://example.com/api';

  Future<List<Book>> fetchBooks() async {
    // ví dụ GET /books trả về mảng JSON
    final url = Uri.parse('$baseUrl/books');
    try {
      final resp = await http.get(url);
      if (resp.statusCode == 200) {
        final List data = json.decode(resp.body);
        return data.map((e) => Book.fromJson(e)).toList();
      } else {
        throw Exception('API error ${resp.statusCode}');
      }
    } catch (e) {
      // fallback: trả về list cứng, dùng assets
      return [
        Book(id: 'book1', title: 'Cuốn sách mẫu 1', author: 'Tác giả A', assetPath: 'assets/books/book1.txt'),
        Book(id: 'book2', title: 'Cuốn sách mẫu 2', author: 'Tác giả B', assetPath: 'assets/books/book2.txt'),
      ];
    }
  }
}
