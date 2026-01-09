import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_constants.dart';

/// API Client for handling all HTTP requests to football-data.org API
/// Includes error handling, rate limit management, and response parsing
class ApiClient {
  final http.Client _httpClient;
  DateTime? _lastRequestTime;
  static const Duration _minRequestInterval = Duration(milliseconds: 6000); // 10 req/min = 6s interval

  ApiClient({http.Client? httpClient}) : _httpClient = httpClient ?? http.Client();

  /// Generic GET request with rate limiting and error handling
  Future<Map<String, dynamic>> get(String endpoint, {Map<String, String>? queryParams}) async {
    await _enforceRateLimit();

    final uri = _buildUri(endpoint, queryParams);
    
    try {
      final response = await _httpClient.get(uri, headers: ApiConstants.headers);
      _lastRequestTime = DateTime.now();

      return _handleResponse(response);
    } catch (e) {
      throw ApiException('Network error: ${e.toString()}');
    }
  }

  /// Build URI with query parameters
  Uri _buildUri(String endpoint, Map<String, String>? queryParams) {
    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    if (queryParams != null && queryParams.isNotEmpty) {
      return uri.replace(queryParameters: queryParams);
    }
    return uri;
  }

  /// Handle HTTP response and parse JSON
  Map<String, dynamic> _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return json.decode(response.body) as Map<String, dynamic>;
      case 400:
        throw ApiException('Bad request: Invalid parameters');
      case 403:
        throw ApiException('Forbidden: Check API key or subscription level');
      case 404:
        throw ApiException('Resource not found');
      case 429:
        throw RateLimitException('Rate limit exceeded. Please wait.');
      case 500:
      case 503:
        throw ApiException('Server error. Please try again later.');
      default:
        throw ApiException('Unexpected error: ${response.statusCode}');
    }
  }

  /// Enforce rate limiting (10 requests per minute)
  Future<void> _enforceRateLimit() async {
    if (_lastRequestTime != null) {
      final timeSinceLastRequest = DateTime.now().difference(_lastRequestTime!);
      if (timeSinceLastRequest < _minRequestInterval) {
        final waitTime = _minRequestInterval - timeSinceLastRequest;
        await Future.delayed(waitTime);
      }
    }
  }

  void dispose() {
    _httpClient.close();
  }
}

/// Base exception for API errors
class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

/// Rate limit specific exception
class RateLimitException extends ApiException {
  RateLimitException(super.message);
}
