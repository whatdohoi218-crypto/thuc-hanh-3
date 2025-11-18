import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), 'restaurant.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT,
        displayName TEXT
      )
      ''');
      await db.execute('''
      CREATE TABLE restaurants(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        address TEXT,
        avgRating REAL
      )
      ''');
      await db.execute('''
      CREATE TABLE reviews(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        restaurantId INTEGER,
        userId INTEGER,
        rating INTEGER,
        comment TEXT,
        imagePath TEXT,
        timestamp TEXT
      )
      ''');

      // Thêm dữ liệu mẫu vào bảng restaurants
      await db.insert('restaurants', {
        'name': 'Nhà hàng A',
        'address': '123 Đường ABC',
        'avgRating': 4.5,
      });
      await db.insert('restaurants', {
        'name': 'Nhà hàng B',
        'address': '456 Đường XYZ',
        'avgRating': 3.8,
      });
    });
  }
}
