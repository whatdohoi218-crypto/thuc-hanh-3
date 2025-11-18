class Review {
  int? id;
  int restaurantId;
  int userId;
  int rating;
  String comment;
  String imagePath;
  String timestamp;

  Review({
    this.id,
    required this.restaurantId,
    required this.userId,
    required this.rating,
    required this.comment,
    required this.imagePath,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'restaurantId': restaurantId,
      'userId': userId,
      'rating': rating,
      'comment': comment,
      'imagePath': imagePath,
      'timestamp': timestamp,
    };
  }

  factory Review.fromMap(Map<String, dynamic> map) {
    return Review(
      id: map['id'] as int?,
      restaurantId: map['restaurantId'] as int,
      userId: map['userId'] as int,
      rating: map['rating'] as int,
      comment: map['comment'] as String,
      imagePath: map['imagePath'] as String,
      timestamp: map['timestamp'] as String,
    );
  }
}
