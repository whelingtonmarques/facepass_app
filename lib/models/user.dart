class User {
  final String userId;
  final String name;

  User({
    required this.userId,
    required this.name,
  });

  Map<String, String> toMap() {
    return {
      'userId': userId,
      'name': name,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      userId: map['userId'] as String? ?? '',
      name: map['name'] as String? ?? '',
    );
  }
}
