 class User {
  String id;
  String name;
  String email;
  String password;
  DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.createdAt,
  });
}