import '../api_client.dart';
import '../../models/competition_detail.dart';
import '../../models/match.dart';
import '../../models/standing.dart';
import '../../models/scorer.dart';

/// Service for fetching competition-related data
class CompetitionsService {
  final ApiClient _apiClient;

  CompetitionsService({ApiClient? apiClient}) 
      : _apiClient = apiClient ?? ApiClient();

  /// Fetch all available competitions
  Future<List<CompetitionDetail>> fetchAllCompetitions() async {
    try {
      final response = await _apiClient.get('/competitions');
      final competitions = response['competitions'] as List;
      return competitions
          .map((c) => CompetitionDetail.fromJson(c as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch competitions: $e');
    }
  }

  /// Fetch competition details by ID
  Future<CompetitionDetail> fetchCompetitionById(int competitionId) async {
    try {
      final response = await _apiClient.get('/competitions/$competitionId');
      return CompetitionDetail.fromJson(response);
    } catch (e) {
      throw Exception('Failed to fetch competition details: $e');
    }
  }

  /// Fetch matches for a competition
  Future<List<Match>> fetchCompetitionMatches(
    int competitionId, {
    String? status,
    int? matchday,
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (status != null) queryParams['status'] = status;
      if (matchday != null) queryParams['matchday'] = matchday.toString();
      if (dateFrom != null) {
        queryParams['dateFrom'] = dateFrom.toIso8601String().split('T')[0];
      }
      if (dateTo != null) {
        queryParams['dateTo'] = dateTo.toIso8601String().split('T')[0];
      }

      final response = await _apiClient.get(
        '/competitions/$competitionId/matches',
        queryParams: queryParams,
      );
      
      final matches = response['matches'] as List;
      return matches
          .map((m) => Match.fromJson(m as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch competition matches: $e');
    }
  }

  /// Fetch standings for a competition
  Future<List<Standing>> fetchCompetitionStandings(int competitionId) async {
    try {
      final response = await _apiClient.get('/competitions/$competitionId/standings');
      final standings = response['standings'] as List;
      return standings
          .map((s) => Standing.fromJson(s as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch standings: $e');
    }
  }

  /// Fetch top scorers for a competition
  Future<List<Scorer>> fetchCompetitionScorers(int competitionId) async {
    try {
      final response = await _apiClient.get('/competitions/$competitionId/scorers');
      final scorers = response['scorers'] as List;
      return scorers
          .map((s) => Scorer.fromJson(s as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch scorers: $e');
    }
  }

  void dispose() {
    _apiClient.dispose();
  }
}
