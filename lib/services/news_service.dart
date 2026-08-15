import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../utils/api_constants.dart';
import '../models/news_model.dart';

class NewsService {
  Future<List<NewsModel>> fetchTopHeadlines({
    required String country,
    required String language,
    int page = 1,
  }) async {
    return _fetchNews(
        "${ApiConstants.topHeadlines}?country=$country&lang=$language&max=10&page=$page&apikey=${ApiConstants.apiKey}");
  }

  Future<List<NewsModel>> fetchByCategory(
    String category, {
    required String country,
    required String language,
    int page = 1,
  }) async {
    final String categoryParam = _mapCategory(category);
    return _fetchNews(
        "${ApiConstants.topHeadlines}?topic=$categoryParam&country=$country&lang=$language&max=10&page=$page&apikey=${ApiConstants.apiKey}");
  }

  Future<List<NewsModel>> searchNews({
    required String query,
    required String country,
    required String language,
    int page = 1,
  }) async {
    final String encodedQuery = Uri.encodeComponent(query);
    return _fetchNews(
        "${ApiConstants.baseUrl}/search?q=$encodedQuery&country=$country&lang=$language&max=10&page=$page&apikey=${ApiConstants.apiKey}");
  }

  String _mapCategory(String category) {
    switch (category) {
      case "Technology":
        return "technology";
      case "Sports":
        return "sports";
      case "Business":
        return "business";
      case "World News":
        return "world";
      case "For You":
      default:
        return "general";
    }
  }

  Future<List<NewsModel>> _fetchNews(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> articles = data['articles'] ?? [];

        return articles
            .where((article) =>
                article['title'] != null &&
                article['image'] != null &&
                article['image'].toString().isNotEmpty)
            .map((article) => NewsModel.fromJson(article))
            .toList();
      } else {
        final Map<String, dynamic> errorData = json.decode(response.body);
        throw Exception(errorData['errors'] != null
            ? errorData['errors'].toString()
            : "Failed to fetch news. Status code: ${response.statusCode}");
      }
    } on SocketException {
      throw Exception("No internet connection. Please check your network.");
    } on HttpException {
      throw Exception("Couldn't find the news. Please try again later.");
    } on FormatException {
      throw Exception("Bad response format from server.");
    } catch (e) {
      print("Error fetching news: $e");
      rethrow;
    }
  }
}
