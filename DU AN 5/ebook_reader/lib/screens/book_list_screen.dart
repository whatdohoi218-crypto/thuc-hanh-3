import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/books_provider.dart';
import '../providers/reader_provider.dart';
import '../widgets/book_tile.dart';
import 'reader_screen.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  @override
  void initState() {
    super.initState();
    final booksProv = Provider.of<BooksProvider>(context, listen: false);
    final readerProv = Provider.of<ReaderProvider>(context, listen: false);

    // load settings & books
    readerProv.loadSettings();
    booksProv.loadBooks();
  }

  @override
  Widget build(BuildContext context) {
    final booksProv = Provider.of<BooksProvider>(context);
    final readerProv = Provider.of<ReaderProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Thư viện')),
      body: booksProv.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: booksProv.books.length,
              itemBuilder: (ctx, i) {
                final b = booksProv.books[i];
                return BookTile(
                  book: b,
                  onTap: () async {
                    await readerProv.openBook(b);
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ReaderScreen()),
                    );
                  },
                );
              },
            ),
    );
  }
}
