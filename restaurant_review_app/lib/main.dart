import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // Thêm để kiểm tra nền tảng
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'screens/restaurant_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb) {
    // Khởi tạo databaseFactory cho các nền tảng không phải web
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  } else {
    // Xử lý riêng cho nền tảng web (nếu cần)
    print('Ứng dụng đang chạy trên nền tảng web.');
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant Review App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RestaurantListScreen(),
    );
  }
}
