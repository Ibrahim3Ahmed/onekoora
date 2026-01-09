import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

/// Service for managing user favorites (teams and competitions)
class FavoritesStorage {
  static const String _favTeamsKey = 'favorite_teams';
  static const String _favCompetitionsKey = 'favorite_competitions';

  final SharedPreferences _prefs;

  FavoritesStorage(this._prefs);

  /// Initialize storage
  static Future<FavoritesStorage> init() async {
    final prefs = await SharedPreferences.getInstance();
    return FavoritesStorage(prefs);
  }

  // ========== Favorite Teams ==========

  /// Get all favorite team IDs
  Future<Set<int>> getFavoriteTeams() async {
    final teamsJson = _prefs.getString(_favTeamsKey);
    if (teamsJson == null) return {};
    
    final List<dynamic> teamsList = json.decode(teamsJson);
    return teamsList.map((id) => id as int).toSet();
  }

  /// Add team to favorites
  Future<bool> addFavoriteTeam(int teamId) async {
    final teams = await getFavoriteTeams();
    teams.add(teamId);
    return _prefs.setString(_favTeamsKey, json.encode(teams.toList()));
  }

  /// Remove team from favorites
  Future<bool> removeFavoriteTeam(int teamId) async {
    final teams = await getFavoriteTeams();
    teams.remove(teamId);
    return _prefs.setString(_favTeamsKey, json.encode(teams.toList()));
  }

  /// Check if team is favorited
  Future<bool> isTeamFavorited(int teamId) async {
    final teams = await getFavoriteTeams();
    return teams.contains(teamId);
  }

  /// Toggle team favorite status
  Future<bool> toggleFavoriteTeam(int teamId) async {
    if (await isTeamFavorited(teamId)) {
      return await removeFavoriteTeam(teamId);
    } else {
      return await addFavoriteTeam(teamId);
    }
  }

  // ========== Favorite Competitions ==========

  /// Get all favorite competition IDs
  Future<Set<int>> getFavoriteCompetitions() async {
    final compsJson = _prefs.getString(_favCompetitionsKey);
    if (compsJson == null) return {};
    
    final List<dynamic> compsList = json.decode(compsJson);
    return compsList.map((id) => id as int).toSet();
  }

  /// Add competition to favorites
  Future<bool> addFavoriteCompetition(int competitionId) async {
    final comps = await getFavoriteCompetitions();
    comps.add(competitionId);
    return _prefs.setString(_favCompetitionsKey, json.encode(comps.toList()));
  }

  /// Remove competition from favorites
  Future<bool> removeFavoriteCompetition(int competitionId) async {
    final comps = await getFavoriteCompetitions();
    comps.remove(competitionId);
    return _prefs.setString(_favCompetitionsKey, json.encode(comps.toList()));
  }

  /// Check if competition is favorited
  Future<bool> isCompetitionFavorited(int competitionId) async {
    final comps = await getFavoriteCompetitions();
    return comps.contains(competitionId);
  }

  /// Toggle competition favorite status
  Future<bool> toggleFavoriteCompetition(int competitionId) async {
    if (await isCompetitionFavorited(competitionId)) {
      return await removeFavoriteCompetition(competitionId);
    } else {
      return await addFavoriteCompetition(competitionId);
    }
  }

  /// Clear all favorites
  Future<bool> clearAllFavorites() async {
    await _prefs.remove(_favTeamsKey);
    await _prefs.remove(_favCompetitionsKey);
    return true;
  }
}
