class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://api.football-data.org/v4';
  
  // API Token
  static const String apiToken = '90a5350029dc4c69b96035183458b61e';
  
  // Endpoints
  static const String competitions = '/competitions';
  static const String matches = '/matches';
  static const String teams = '/teams';
  static const String standings = '/standings';
  
  // Competition IDs (Popular Leagues)
  static const int premierLeague = 2021; // Premier League
  static const int laLiga = 2014; // La Liga
  static const int bundesliga = 2002; // Bundesliga
  static const int serieA = 2019; // Serie A
  static const int ligue1 = 2015; // Ligue 1
  static const int championsLeague = 2001; // Champions League
  static const int europaLeague = 2146; // Europa League
  static const int worldCup = 2000; // FIFA World Cup
  
  // Headers
  static Map<String, String> get headers => {
    'X-Auth-Token': apiToken,
    'Content-Type': 'application/json',
  };
}
