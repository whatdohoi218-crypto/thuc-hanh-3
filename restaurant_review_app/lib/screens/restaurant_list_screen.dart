import 'package:flutter/material.dart';
import '../db/db_service.dart';
import '../models/restaurant.dart';
import 'review_screen.dart'; // <- Đúng, file phải nằm lib/screens/review_screen.dart


class RestaurantListScreen extends StatelessWidget {
  final DBService dbService = DBService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nhà hàng')),
      body: FutureBuilder(
        future: dbService.getRestaurants(),
        builder: (context, snapshot) {
          // Xử lý lỗi
          if (snapshot.hasError) {
            return Center(
              child: Text('Đã xảy ra lỗi: ${snapshot.error}'),
            );
          }

          // Hiển thị khi đang tải
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          // Kiểm tra dữ liệu null
          if (!snapshot.hasData || snapshot.data == null) {
            return Center(child: Text('Không có dữ liệu.'));
          }

          final restaurants = snapshot.data as List<Restaurant>;
          return ListView.builder(
            itemCount: restaurants.length,
            itemBuilder: (context, index) {
              final r = restaurants[index];
              return ListTile(
                title: Text(r.name),
                subtitle: Text('Điểm trung bình: ${r.avgRating.toStringAsFixed(1)}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReviewScreen(restaurant: r),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
