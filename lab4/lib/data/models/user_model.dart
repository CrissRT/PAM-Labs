import '../../domain/entities/user.dart';

/// Data Model (DTO) pentru User
/// Responsabil pentru serializarea/deserializarea JSON
class UserModel extends User {
  const UserModel({
    required super.name,
    required super.notifications,
  });

  /// Factory pentru crearea din JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] as String,
      notifications: json['notifications'] as int,
    );
  }

  /// Conversie la JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'notifications': notifications,
    };
  }

  /// Conversie la Entity
  User toEntity() {
    return User(
      name: name,
      notifications: notifications,
    );
  }
}
