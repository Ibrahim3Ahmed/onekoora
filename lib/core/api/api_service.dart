import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_constants.dart';

class ApiService {
  /// Fetch all available competitions
  Future<Map<String, dynamic>> getCompetitions() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.competitions}'),
        headers: ApiConstants.headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load competitions: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching competitions: $e');
    }
  }

  /// Fetch competition details by ID
  Future<Map<String, dynamic>> getCompetition(int competitionId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.competitions}/$competitionId'),
        headers: ApiConstants.headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load competition: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching competition: $e');
    }
  }

  /// Fetch teams for a specific competition
  Future<Map<String, dynamic>> getTeamsByCompetition(int competitionId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.competitions}/$competitionId/teams'),
        headers: ApiConstants.headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load teams: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching teams: $e');
    }
  }

  /// Fetch team details including squad
  Future<Map<String, dynamic>> getTeam(int teamId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.teams}/$teamId'),
        headers: ApiConstants.headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load team: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching team: $e');
    }
  }

  /// Fetch matches for a specific competition
  Future<Map<String, dynamic>> getMatchesByCompetition(
    int competitionId, {
    String? status, // SCHEDULED, LIVE, IN_PLAY, PAUSED, FINISHED, POSTPONED, SUSPENDED, CANCELLED
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (status != null) queryParams['status'] = status;
      if (dateFrom != null) queryParams['dateFrom'] = dateFrom;
      if (dateTo != null) queryParams['dateTo'] = dateTo;

      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.competitions}/$competitionId/matches',
      ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);

      final response = await http.get(uri, headers: ApiConstants.headers);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load matches: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching matches: $e');
    }
  }

  /// Fetch all matches (across all competitions)
  Future<Map<String, dynamic>> getAllMatches({
    String? status,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (status != null) queryParams['status'] = status;
      if (dateFrom != null) queryParams['dateFrom'] = dateFrom;
      if (dateTo != null) queryParams['dateTo'] = dateTo;

      final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.matches}')
          .replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);

      final response = await http.get(uri, headers: ApiConstants.headers);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load matches: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching matches: $e');
    }
  }

  /// Fetch standings for a specific competition
  Future<Map<String, dynamic>> getStandings(int competitionId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.competitions}/$competitionId/standings'),
        headers: ApiConstants.headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load standings: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching standings: $e');
    }
  }

  /// Fetch matches for a specific team
  Future<Map<String, dynamic>> getMatchesByTeam(
    int teamId, {
    String? status,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (status != null) queryParams['status'] = status;
      if (dateFrom != null) queryParams['dateFrom'] = dateFrom;
      if (dateTo != null) queryParams['dateTo'] = dateTo;

      final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.teams}/$teamId/matches')
          .replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);

      final response = await http.get(uri, headers: ApiConstants.headers);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load team matches: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching team matches: $e');
    }
  }

  /// Get live matches
  Future<Map<String, dynamic>> getLiveMatches() async {
    return getAllMatches(status: 'IN_PLAY');
  }

  /// Get today's matches
  Future<Map<String, dynamic>> getTodayMatches() async {
    final today = DateTime.now();
    final dateStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    return getAllMatches(dateFrom: dateStr, dateTo: dateStr);
  }

  /// Get upcoming matches
  Future<Map<String, dynamic>> getUpcomingMatches({int days = 7}) async {
    final today = DateTime.now();
    final future = today.add(Duration(days: days));
    final dateFrom = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    final dateTo = '${future.year}-${future.month.toString().padLeft(2, '0')}-${future.day.toString().padLeft(2, '0')}';
    return getAllMatches(status: 'SCHEDULED', dateFrom: dateFrom, dateTo: dateTo);
  }

  /// Get finished matches
  Future<Map<String, dynamic>> getFinishedMatches({int days = 7}) async {
    final today = DateTime.now();
    final past = today.subtract(Duration(days: days));
    final dateFrom = '${past.year}-${past.month.toString().padLeft(2, '0')}-${past.day.toString().padLeft(2, '0')}';
    final dateTo = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    return getAllMatches(status: 'FINISHED', dateFrom: dateFrom, dateTo: dateTo);
  }

  /// Get yesterday's finished matches
  Future<Map<String, dynamic>> getYesterdayMatches() async {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    final dateStr = '${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';
    return getAllMatches(status: 'FINISHED', dateFrom: dateStr, dateTo: dateStr);
  }

  /// Get tomorrow's scheduled matches
  Future<Map<String, dynamic>> getTomorrowMatches() async {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    final dateStr = '${tomorrow.year}-${tomorrow.month.toString().padLeft(2, '0')}-${tomorrow.day.toString().padLeft(2, '0')}';
    return getAllMatches(status: 'SCHEDULED', dateFrom: dateStr, dateTo: dateStr);
  }

  /// Get match details by ID
  Future<Map<String, dynamic>> getMatchDetails(int matchId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.matches}/$matchId'),
        headers: ApiConstants.headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load match details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching match details: $e');
    }
  }
}
