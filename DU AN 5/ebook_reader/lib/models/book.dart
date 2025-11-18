class Book {
  final String id; // dùng id để map với DB
  final String title;
  final String author;
  final String assetPath; // đường dẫn file trong assets nếu có
  final String? description;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.assetPath,
    this.description,
  });

  factory Book.fromJson(Map<String, dynamic> json) => Book(
        id: json['id'].toString(),
        title: json['title'] ?? 'No title',
        author: json['author'] ?? 'Unknown',
        assetPath: json['assetPath'] ?? '',
        description: json['description'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'assetPath': assetPath,
        'description': description,
      };
}
