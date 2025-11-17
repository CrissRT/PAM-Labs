import '../../domain/entities/feed_data.dart';
import 'user_model.dart';
import 'course_model.dart';
import 'category_model.dart';

/// Data Model (DTO) pentru Feed Data
class FeedDataModel extends FeedData {
  const FeedDataModel({
    required super.user,
    required super.continueWatching,
    required super.categories,
    required super.suggestions,
    required super.topCourses,
  });

  factory FeedDataModel.fromJson(Map<String, dynamic> json) {
    return FeedDataModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      continueWatching: (json['continueWatching'] as List<dynamic>)
          .map((e) => CourseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      categories: (json['categories'] as List<dynamic>)
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      suggestions: (json['suggestions'] as List<dynamic>)
          .map((e) => CourseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      topCourses: (json['topCourses'] as List<dynamic>)
          .map((e) => CourseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': (user as UserModel).toJson(),
      'continueWatching': continueWatching.map((e) => (e as CourseModel).toJson()).toList(),
      'categories': categories.map((e) => (e as CategoryModel).toJson()).toList(),
      'suggestions': suggestions.map((e) => (e as CourseModel).toJson()).toList(),
      'topCourses': topCourses.map((e) => (e as CourseModel).toJson()).toList(),
    };
  }

  FeedData toEntity() {
    return FeedData(
      user: user,
      continueWatching: continueWatching,
      categories: categories,
      suggestions: suggestions,
      topCourses: topCourses,
    );
  }
}
