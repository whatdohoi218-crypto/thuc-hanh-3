import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/reader_settings.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'ebook_reader.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    // bảng lưu trang cuối đọc của từng sách
    await db.execute('''
      CREATE TABLE last_pages(
        id TEXT PRIMARY KEY,
        lastPage INTEGER
      )
    ''');

    // bảng lưu cài đặt đọc
    await db.execute('''
      CREATE TABLE settings(
        key TEXT PRIMARY KEY,
        value TEXT
      )
    ''');

    // nếu muốn lưu object setting toàn bộ:
    await db.execute('''
      CREATE TABLE reader_settings(
        id INTEGER PRIMARY KEY,
        darkMode INTEGER,
        fontSize REAL
      )
    ''');

    // insert default settings
    await db.insert('reader_settings', {'id': 1, 'darkMode': 0, 'fontSize': 18.0});
  }

  // last page
  Future<void> saveLastPage(String bookId, int page) async {
    final db = await database;
    await db.insert(
      'last_pages',
      {'id': bookId, 'lastPage': page},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> getLastPage(String bookId) async {
    final db = await database;
    final res = await db.query('last_pages', where: 'id = ?', whereArgs: [bookId]);
    if (res.isNotEmpty) return res.first['lastPage'] as int;
    return 0;
  }

  // settings
  Future<ReaderSettings> getSettings() async {
    final db = await database;
    final res = await db.query('reader_settings', where: 'id = ?', whereArgs: [1]);
    if (res.isNotEmpty) {
      return ReaderSettings.fromMap(res.first);
    }
    return ReaderSettings(darkMode: false, fontSize: 18.0);
  }

  Future<void> saveSettings(ReaderSettings s) async {
    final db = await database;
    await db.update('reader_settings', s.toMap(), where: 'id = ?', whereArgs: [1]);
  }
}
