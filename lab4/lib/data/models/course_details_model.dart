import '../../domain/entities/course_details.dart';

/// Data Model (DTO) pentru Course Details
class CourseDetailsModel extends CourseDetails {
  const CourseDetailsModel({
    required super.id,
    required super.title,
    required super.institute,
    required super.rating,
    required super.image,
    required super.description,
    required super.lessons,
    required super.duration,
    required super.level,
  });

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      id: json['id'] as String,
      title: json['title'] as String,
      institute: json['institute'] as String,
      rating: (json['rating'] as num).toDouble(),
      image: json['image'] as String,
      description: json['description'] as String,
      lessons: (json['lessons'] as List<dynamic>).map((e) => e as String).toList(),
      duration: json['duration'] as int,
      level: json['level'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'institute': institute,
      'rating': rating,
      'image': image,
      'description': description,
      'lessons': lessons,
      'duration': duration,
      'level': level,
    };
  }

  CourseDetails toEntity() {
    return CourseDetails(
      id: id,
      title: title,
      institute: institute,
      rating: rating,
      image: image,
      description: description,
      lessons: lessons,
      duration: duration,
      level: level,
    );
  }
}
