import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_article.dart';

class NewsService {
  static const String _apiKey = 'pub_8fc70e3a67824ff6ac71bcc414d7fadb';
  static const String _baseUrl = 'https://newsdata.io/api/1/news';

  Future<List<NewsArticle>> fetchFootballNews({
    String language = 'en',
    int page = 1,
  }) async {
    try {
      final uri = Uri.parse(_baseUrl).replace(queryParameters: {
        'apikey': _apiKey,
        'q': 'football OR soccer',
        'language': language,
        'category': 'sports',
      });

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List<dynamic>?;

        if (results != null) {
          return results
              .map((json) => NewsArticle.fromJson(json as Map<String, dynamic>))
              .toList();
        }
        return [];
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }
}
