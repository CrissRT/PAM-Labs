import 'package:dartz/dartz.dart';
import '../core/failures.dart';
import '../entities/feed_data.dart';
import '../entities/course_details.dart';

/// Repository Interface pentru Feed
/// Definește contractul pe care trebuie să îl implementeze Data Layer
abstract class FeedRepository {
  /// Încarcă datele feed-ului de la API
  /// Returns: Either with Failure or FeedData
  Future<Either<Failure, FeedData>> getFeedData({String apiVersion = 'v1'});

  /// Încarcă detaliile unui curs specific
  /// Returns: Either with Failure or CourseDetails
  Future<Either<Failure, CourseDetails>> getCourseDetails({
    required String courseId,
    String apiVersion = 'v1',
  });
}
