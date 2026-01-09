import 'dart:convert';
import 'dart:io';
import 'package:onekoora/core/api/api_service.dart';
import 'package:onekoora/core/api/api_constants.dart';



void main() async {
  final apiService = ApiService();
  final outputDir = Directory('data_export');
  
  // Create output directory if it doesn't exist
  if (!await outputDir.exists()) {
    await outputDir.create();
  }

  print('🔄 Starting data fetch from football-data.org API...\n');

  try {
    // 1. Fetch all competitions
    print('📋 Fetching competitions...');
    final competitions = await apiService.getCompetitions();
    await _saveJson(competitions, 'data_export/competitions.json');
    print('✅ Competitions saved\n');

    // Competition IDs to fetch detailed data for
    final competitionIds = [
      {'id': ApiConstants.premierLeague, 'name': 'Premier League'},
      {'id': ApiConstants.championsLeague, 'name': 'Champions League'},
      {'id': ApiConstants.laLiga, 'name': 'La Liga'},
    ];

    final allData = <String, dynamic>{};

    for (var comp in competitionIds) {
      final id = comp['id'] as int;
      final name = comp['name'] as String;
      
      print('⚽ Processing $name (ID: $id)...');
      
      final competitionData = <String, dynamic>{};

      // 2. Fetch competition details
      try {
        print('  - Fetching competition details...');
        final compDetails = await apiService.getCompetition(id);
        competitionData['competition'] = compDetails;
        print('  ✅ Competition details fetched');
      } catch (e) {
        print('  ❌ Error fetching competition: $e');
      }

      // 3. Fetch teams
      try {
        print('  - Fetching teams...');
        final teams = await apiService.getTeamsByCompetition(id);
        competitionData['teams'] = teams;
        print('  ✅ Teams fetched (${teams['teams']?.length ?? 0} teams)');
      } catch (e) {
        print('  ❌ Error fetching teams: $e');
      }

      // 4. Fetch matches (all statuses)
      try {
        print('  - Fetching all matches...');
        final matches = await apiService.getMatchesByCompetition(id);
        competitionData['matches'] = matches;
        print('  ✅ Matches fetched (${matches['matches']?.length ?? 0} matches)');
      } catch (e) {
        print('  ❌ Error fetching matches: $e');
      }

      // 5. Fetch live matches
      try {
        print('  - Fetching live matches...');
        final liveMatches = await apiService.getMatchesByCompetition(id, status: 'IN_PLAY');
        competitionData['liveMatches'] = liveMatches;
        print('  ✅ Live matches fetched (${liveMatches['matches']?.length ?? 0} live)');
      } catch (e) {
        print('  ❌ Error fetching live matches: $e');
      }

      // 6. Fetch upcoming matches
      try {
        print('  - Fetching upcoming matches...');
        final upcomingMatches = await apiService.getMatchesByCompetition(id, status: 'SCHEDULED');
        competitionData['upcomingMatches'] = upcomingMatches;
        print('  ✅ Upcoming matches fetched (${upcomingMatches['matches']?.length ?? 0} upcoming)');
      } catch (e) {
        print('  ❌ Error fetching upcoming matches: $e');
      }

      // 7. Fetch finished matches  
      try {
        print('  - Fetching finished matches...');
        final finishedMatches = await apiService.getMatchesByCompetition(id, status: 'FINISHED');
        competitionData['finishedMatches'] = finishedMatches;
        print('  ✅ Finished matches fetched (${finishedMatches['matches']?.length ?? 0} finished)');
      } catch (e) {
        print('  ❌ Error fetching finished matches: $e');
      }

      // 8. Fetch standings
      try {
        print('  - Fetching standings...');
        final standings = await apiService.getStandings(id);
        competitionData['standings'] = standings;
        print('  ✅ Standings fetched');
      } catch (e) {
        print('  ❌ Error fetching standings: $e');
      }

      // Save individual competition data
      final fileName = name.toLowerCase().replaceAll(' ', '_');
      await _saveJson(competitionData, 'data_export/$fileName.json');
      
      allData[name] = competitionData;
      print('✅ $name data saved\n');
      
      // Wait 1 second between competitions to respect rate limits
      await Future.delayed(Duration(seconds: 1));
    }

    // Save combined data
    await _saveJson(allData, 'data_export/all_competitions.json');
    
    print('\n🎉 Data export completed successfully!');
    print('📁 Files saved in: data_export/');
    print('\nFiles created:');
    print('  - competitions.json (all available competitions)');
    print('  - premier_league.json (Premier League complete data)');
    print('  - champions_league.json (Champions League complete data)');
    print('  - la_liga.json (La Liga complete data)');
    print('  - all_competitions.json (combined data)');
    
  } catch (e) {
    print('\n❌ Fatal error: $e');
  }
}

Future<void> _saveJson(Map<String, dynamic> data, String filePath) async {
  final file = File(filePath);
  final jsonString = JsonEncoder.withIndent('  ').convert(data);
  await file.writeAsString(jsonString);
}
