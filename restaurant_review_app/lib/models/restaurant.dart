class Restaurant {
  int? id;
  String name;
  String address;
  double avgRating;

  Restaurant({this.id, required this.name, required this.address, this.avgRating = 0});

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'address': address, 'avgRating': avgRating};
  }
}
