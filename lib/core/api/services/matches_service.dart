import '../api/api_client.dart';
import '../models/match.dart';

/// Service for fetching match-related data
class MatchesService {
  final ApiClient _apiClient;

  MatchesService({ApiClient? apiClient}) 
      : _apiClient = apiClient ?? ApiClient();

  /// Fetch matches by date (today/yesterday/tomorrow)
  Future<List<Match>> fetchMatchesByDate({
    DateTime? date,
    String? status,
  }) async {
    try {
      final targetDate = date ?? DateTime.now();
      final dateString = targetDate.toIso8601String().split('T')[0];
      
      final queryParams = <String, String>{
        'dateFrom': dateString,
        'dateTo': dateString,
      };
      
      if (status != null) {
        queryParams['status'] = status;
      }

      final response = await _apiClient.get(
        '/matches',
        queryParams: queryParams,
      );
      
      final matches = response['matches'] as List;
      return matches
          .map((m) => Match.fromJson(m as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch matches by date: $e');
    }
  }

  /// Fetch today's matches
  Future<List<Match>> fetchTodayMatches({String? status}) async {
    return fetchMatchesByDate(date: DateTime.now(), status: status);
  }

  /// Fetch yesterday's matches
  Future<List<Match>> fetchYesterdayMatches() async {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return fetchMatchesByDate(date: yesterday, status: 'FINISHED');
  }

  /// Fetch tomorrow's matches
  Future<List<Match>> fetchTomorrowMatches() async {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return fetchMatchesByDate(date: tomorrow, status: 'SCHEDULED');
  }

  /// Fetch all live matches (IN_PLAY status)
  Future<List<Match>> fetchLiveMatches() async {
    try {
      final response = await _apiClient.get(
        '/matches',
        queryParams: {'status': 'IN_PLAY'},
      );
      
      final matches = response['matches'] as List;
      return matches
          .map((m) => Match.fromJson(m as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch live matches: $e');
    }
  }

  /// Fetch matches by competition
  Future<List<Match>> fetchMatchesByCompetition(
    int competitionId, {
    String? status,
    int? matchday,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (status != null) queryParams['status'] = status;
      if (matchday != null) queryParams['matchday'] = matchday.toString();

      final response = await _apiClient.get(
        '/competitions/$competitionId/matches',
        queryParams: queryParams,
      );
      
      final matches = response['matches'] as List;
      return matches
          .map((m) => Match.fromJson(m as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch matches by competition: $e');
    }
  }

  /// Fetch matches by team
  Future<List<Match>> fetchMatchesByTeam(
    int teamId, {
    String? status,
    int? limit,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (status != null) queryParams['status'] = status;
      if (limit != null) queryParams['limit'] = limit.toString();

      final response = await _apiClient.get(
        '/teams/$teamId/matches',
        queryParams: queryParams,
      );
      
      final matches = response['matches'] as List;
      return matches
          .map((m) => Match.fromJson(m as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch matches by team: $e');
    }
  }

  /// Fetch match details by ID
  Future<Match> fetchMatchDetails(int matchId) async {
    try {
      final response = await _apiClient.get('/matches/$matchId');
      return Match.fromJson(response);
    } catch (e) {
      throw Exception('Failed to fetch match details: $e');
    }
  }

  void dispose() {
    _apiClient.dispose();
  }
}
