class User {
  int? id;
  String email;
  String displayName;

  User({this.id, required this.email, required this.displayName});

  Map<String, dynamic> toMap() {
    return {'id': id, 'email': email, 'displayName': displayName};
  }
}
