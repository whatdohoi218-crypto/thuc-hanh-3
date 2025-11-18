import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../db/db_service.dart';
import '../models/restaurant.dart';
import '../models/review.dart';

class ReviewScreen extends StatefulWidget {
  final Restaurant restaurant;

  ReviewScreen({required this.restaurant});

  @override
  _ReviewScreenState createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final DBService dbService = DBService();
  List<Review> reviews = [];
  bool isLoading = true;

  int rating = 5;
  TextEditingController commentController = TextEditingController();
  String? imagePath;

  @override
  void initState() {
    super.initState();
    loadReviews();
  }

  Future<void> loadReviews() async {
    setState(() {
      isLoading = true;
    });
    reviews = await dbService.getReviews(widget.restaurant.id!);
    setState(() {
      isLoading = false;
    });
  }

  Future<void> pickImage() async {
    if (kIsWeb) return; // web không hỗ trợ chọn ảnh
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        imagePath = pickedFile.path;
      });
    }
  }

  Future<void> addReview() async {
    if (commentController.text.isEmpty) return;
    Review newReview = Review(
      restaurantId: widget.restaurant.id!,
      userId: 1,
      rating: rating,
      comment: commentController.text,
      imagePath: imagePath ?? '',
      timestamp: DateTime.now().toIso8601String(),
    );
    await dbService.insertReview(newReview);
    commentController.clear();
    imagePath = null;
    await loadReviews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Đánh giá ${widget.restaurant.name}')),
      body: Column(
        children: [
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : reviews.isEmpty
                    ? Center(child: Text('Chưa có đánh giá nào.'))
                    : ListView.builder(
                        itemCount: reviews.length,
                        itemBuilder: (context, index) {
                          final r = reviews[index];
                          return ListTile(
                            leading: r.imagePath.isNotEmpty && !kIsWeb
                                ? Image.file(File(r.imagePath),
                                    width: 50, height: 50, fit: BoxFit.cover)
                                : Icon(Icons.restaurant),
                            title: Text('Rating: ${r.rating}/5'),
                            subtitle: Text(r.comment),
                            trailing: Text(r.timestamp.split('T')[0]),
                          );
                        },
                      ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('Điểm:'),
                    SizedBox(width: 10),
                    DropdownButton<int>(
                      value: rating,
                      items: [1, 2, 3, 4, 5]
                          .map((e) => DropdownMenuItem(value: e, child: Text('$e')))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => rating = val);
                      },
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: pickImage,
                      child: Text('Chọn ảnh'),
                    ),
                  ],
                ),
                TextField(
                  controller: commentController,
                  decoration: InputDecoration(labelText: 'Bình luận'),
                ),
                SizedBox(height: 5),
                ElevatedButton(
                  onPressed: addReview,
                  child: Text('Gửi đánh giá'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
