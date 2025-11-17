import '../../domain/entities/course.dart';

/// Data Model (DTO) pentru Course
class CourseModel extends Course {
  const CourseModel({
    required super.id,
    required super.title,
    required super.institute,
    required super.rating,
    required super.image,
    super.progress,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      institute: json['institute'] as String,
      rating: (json['rating'] as num).toDouble(),
      image: json['image'] as String,
      progress: json['progress'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'institute': institute,
      'rating': rating,
      'image': image,
      if (progress != null) 'progress': progress,
    };
  }

  Course toEntity() {
    return Course(
      id: id,
      title: title,
      institute: institute,
      rating: rating,
      image: image,
      progress: progress,
    );
  }
}
