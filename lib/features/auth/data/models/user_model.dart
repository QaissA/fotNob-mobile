import 'package:fotmob_clone/features/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.locale,
    required super.createdAt,
    super.displayName,
    super.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      locale: json['locale'] as String? ?? 'en',
      createdAt: json['createdAt'] as String,
    );
  }
}
