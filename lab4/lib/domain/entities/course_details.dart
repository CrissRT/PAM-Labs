import 'package:equatable/equatable.dart';

/// Domain Entity - Course Details
/// Reprezintă detaliile complete ale unui curs
class CourseDetails extends Equatable {
  final String id;
  final String title;
  final String institute;
  final double rating;
  final String image;
  final String description;
  final List<String> lessons;
  final int duration; // în minute
  final String level;

  const CourseDetails({
    required this.id,
    required this.title,
    required this.institute,
    required this.rating,
    required this.image,
    required this.description,
    required this.lessons,
    required this.duration,
    required this.level,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        institute,
        rating,
        image,
        description,
        lessons,
        duration,
        level,
      ];
}
