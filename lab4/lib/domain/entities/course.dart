import 'package:equatable/equatable.dart';

/// Domain Entity - Course
/// Reprezintă un curs în domeniul aplicației
class Course extends Equatable {
  final String id;
  final String title;
  final String institute;
  final double rating;
  final String image;
  final int? progress; // Optional pentru continueWatching

  const Course({
    required this.id,
    required this.title,
    required this.institute,
    required this.rating,
    required this.image,
    this.progress,
  });

  @override
  List<Object?> get props => [id, title, institute, rating, image, progress];
}
