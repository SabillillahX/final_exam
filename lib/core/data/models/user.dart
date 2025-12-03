class User {
  final int id;
  final String name;
  final String email;
  final String? emailVerifiedAt;
  final String? googleId;
  final String? avatar;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    this.googleId,
    this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'],
      googleId: json['google_id'],
      avatar: json['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'email_verified_at': emailVerifiedAt,
      'google_id': googleId,
      'avatar': avatar,
    };
  }
}