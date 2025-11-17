import 'package:dartz/dartz.dart';
import '../../domain/core/failures.dart';
import '../../domain/entities/feed_data.dart';
import '../../domain/entities/course_details.dart';
import '../../domain/repositories/feed_repository.dart';
import '../datasources/feed_remote_data_source.dart';

/// Implementarea Repository-ului
/// Această clasă face legătura între Domain și Data layer
class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remoteDataSource;

  FeedRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, FeedData>> getFeedData({String apiVersion = 'v1'}) async {
    try {
      final feedDataModel = await remoteDataSource.getFeedData(apiVersion);
      return Right(feedDataModel.toEntity());
    } on Exception catch (e) {
      // Determinăm tipul de eroare
      if (e.toString().contains('Failed to load')) {
        return Left(ServerFailure('Server error: ${e.toString()}'));
      } else if (e.toString().contains('SocketException')) {
        return Left(ConnectionFailure('No internet connection'));
      } else {
        return Left(ParsingFailure('Error parsing data: ${e.toString()}'));
      }
    }
  }

  @override
  Future<Either<Failure, CourseDetails>> getCourseDetails({
    required String courseId,
    String apiVersion = 'v1',
  }) async {
    try {
      final courseDetailsModel = await remoteDataSource.getCourseDetails(courseId, apiVersion);
      return Right(courseDetailsModel.toEntity());
    } on Exception catch (e) {
      if (e.toString().contains('Failed to load')) {
        return Left(ServerFailure('Server error: ${e.toString()}'));
      } else if (e.toString().contains('SocketException')) {
        return Left(ConnectionFailure('No internet connection'));
      } else {
        return Left(ParsingFailure('Error parsing data: ${e.toString()}'));
      }
    }
  }
}
