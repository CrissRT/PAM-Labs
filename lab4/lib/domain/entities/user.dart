import 'package:equatable/equatable.dart';

/// Domain Entity - User
/// Reprezintă utilizatorul în domeniul aplicației
class User extends Equatable {
  final String name;
  final int notifications;

  const User({
    required this.name,
    required this.notifications,
  });

  @override
  List<Object?> get props => [name, notifications];
}
