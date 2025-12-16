class User {
  //ユーザーモデル
  final String id;
  final String name;
  final String email;
  final String hasedPassword;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.hasedPassword,
    required this.createdAt,
    required this.updatedAt,
  });
}
