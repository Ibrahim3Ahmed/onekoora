import '../api/api_client.dart';
import '../models/team_detail.dart';
import '../models/match.dart';

/// Service for fetching team-related data
class TeamsService {
  final ApiClient _apiClient;

  TeamsService({ApiClient? apiClient}) 
      : _apiClient = apiClient ?? ApiClient();

  /// Fetch team details by ID
  Future<TeamDetail> fetchTeamById(int teamId) async {
    try {
      final response = await _apiClient.get('/teams/$teamId');
      return TeamDetail.fromJson(response);
    } catch (e) {
      throw Exception('Failed to fetch team details: $e');
    }
  }

  /// Fetch teams by competition
  Future<List<TeamDetail>> fetchTeamsByCompetition(int competitionId) async {
    try {
      final response = await _apiClient.get('/competitions/$competitionId/teams');
      final teams = response['teams'] as List;
      return teams
          .map((t) => TeamDetail.fromJson(t as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch teams by competition: $e');
    }
  }

  /// Fetch team matches
  Future<List<Match>> fetchTeamMatches(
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
      throw Exception('Failed to fetch team matches: $e');
    }
  }

  void dispose() {
    _apiClient.dispose();
  }
}
