import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/reader_provider.dart';
import 'providers/books_provider.dart';
import 'screens/book_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ReaderProvider()),
        ChangeNotifierProvider(create: (_) => BooksProvider()),
      ],
      child: Consumer<ReaderProvider>(
        builder: (context, reader, _) {
          bool isDark = reader.settings.darkMode;

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Sách điện tử',
            theme: ThemeData(
              brightness: isDark ? Brightness.dark : Brightness.light,
              textTheme: TextTheme(
                bodyMedium: TextStyle(fontSize: reader.settings.fontSize),
              ),
            ),
            home: BookListScreen(),
          );
        },
      ),
    );
  }
}
