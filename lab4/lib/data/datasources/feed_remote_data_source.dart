import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/feed_data_model.dart';
import '../models/course_details_model.dart';

/// Remote Data Source pentru API calls
/// Responsabil pentru comunicarea cu API-ul
class FeedRemoteDataSource {
  final http.Client client;
  static const String baseUrl = 'https://test-api-jlbn.onrender.com';

  FeedRemoteDataSource({http.Client? client}) : client = client ?? http.Client();

  /// Încarcă datele feed-ului de la API
  /// [apiVersion] - versiunea API-ului (v1, v2, v3, v4, v5)
  Future<FeedDataModel> getFeedData(String apiVersion) async {
    final url = Uri.parse('$baseUrl/$apiVersion/feed');

    try {
      final response = await client.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return FeedDataModel.fromJson(jsonData);
      } else {
        throw Exception('Failed to load feed data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching feed data: $e');
    }
  }

  /// Încarcă detaliile unui curs specific
  /// [courseId] - ID-ul cursului
  /// [apiVersion] - versiunea API-ului
  Future<CourseDetailsModel> getCourseDetails(String courseId, String apiVersion) async {
    final url = Uri.parse('$baseUrl/$apiVersion/feed/details?id=$courseId');

    try {
      final response = await client.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return CourseDetailsModel.fromJson(jsonData);
      } else {
        throw Exception('Failed to load course details. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching course details: $e');
    }
  }

  /// Închide clientul HTTP
  void dispose() {
    client.close();
  }
}
