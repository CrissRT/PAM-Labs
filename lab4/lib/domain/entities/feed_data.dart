import 'package:equatable/equatable.dart';
import 'user.dart';
import 'course.dart';
import 'category.dart';

/// Domain Entity - Feed Data
/// Reprezintă datele complete ale feed-ului
class FeedData extends Equatable {
  final User user;
  final List<Course> continueWatching;
  final List<Category> categories;
  final List<Course> suggestions;
  final List<Course> topCourses;

  const FeedData({
    required this.user,
    required this.continueWatching,
    required this.categories,
    required this.suggestions,
    required this.topCourses,
  });

  @override
  List<Object?> get props => [
        user,
        continueWatching,
        categories,
        suggestions,
        topCourses,
      ];
}
