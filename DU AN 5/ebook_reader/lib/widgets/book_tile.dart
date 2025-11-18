import 'package:flutter/material.dart';
import '../models/book.dart';

class BookTile extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;
  const BookTile({required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(book.title),
      subtitle: Text(book.author),
      trailing: Icon(Icons.arrow_forward_ios),
      onTap: onTap,
    );
  }
}
