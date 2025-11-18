import 'database_helper.dart';
import '../models/user.dart';
import '../models/restaurant.dart';
import '../models/review.dart';

class DBService {
  final dbHelper = DatabaseHelper();

  // Thêm user
  Future<int> insertUser(User user) async {
    final db = await dbHelper.db;
    return await db.insert('users', user.toMap());
  }

  // Thêm nhà hàng
  Future<int> insertRestaurant(Restaurant r) async {
    final db = await dbHelper.db;
    return await db.insert('restaurants', r.toMap());
  }

  // Thêm review và cập nhật điểm trung bình
  Future<int> insertReview(Review r) async {
    final db = await dbHelper.db;
    int id = await db.insert('reviews', r.toMap());
    await updateAvgRating(r.restaurantId);
    return id;
  }

  // Cập nhật điểm trung bình của nhà hàng
  Future<void> updateAvgRating(int restaurantId) async {
    final db = await dbHelper.db;
    final result = await db.rawQuery(
      'SELECT AVG(rating) as avg FROM reviews WHERE restaurantId = ?',
      [restaurantId],
    );
    double avg = result[0]['avg'] != null
        ? double.tryParse(result[0]['avg'].toString()) ?? 0
        : 0;
    await db.update(
      'restaurants',
      {'avgRating': avg},
      where: 'id=?',
      whereArgs: [restaurantId],
    );
  }

  // Lấy danh sách nhà hàng
  Future<List<Restaurant>> getRestaurants() async {
    final db = await dbHelper.db;
    final result = await db.query('restaurants');
    return result.map((e) => Restaurant(
      id: e['id'] as int?,
      name: e['name'] as String,
      address: e['address'] as String,
      avgRating: (e['avgRating'] as num?)?.toDouble() ?? 0,
    )).toList();
  }

  // Lấy danh sách review theo nhà hàng
  Future<List<Review>> getReviews(int restaurantId) async {
    final db = await dbHelper.db;
    final result = await db.query(
      'reviews',
      where: 'restaurantId=?',
      whereArgs: [restaurantId],
    );
    return result.map((e) => Review(
      id: e['id'] as int?,
      restaurantId: e['restaurantId'] as int,
      userId: e['userId'] as int,
      rating: e['rating'] as int,
      comment: e['comment'] as String,
      imagePath: e['imagePath'] as String,
      timestamp: e['timestamp'] as String,
    )).toList();
  }
}
