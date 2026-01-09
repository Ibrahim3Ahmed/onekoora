import '../../../core/models/competition.dart';

class LeaguesData {
  static final List<Competition> popularLeagues = [
    Competition(
      id: 2021,
      name: 'Premier League',
      code: 'PL',
      type: 'LEAGUE',
      emblem: 'https://crests.football-data.org/PL.png',
      area: Area(
        id: 2072,
        name: 'England',
        code: 'ENG',
        flag: 'https://crests.football-data.org/770.svg',
      ),
      isFavorite: true,
    ),
    Competition(
      id: 2014,
      name: 'La Liga',
      code: 'PD',
      type: 'LEAGUE',
      emblem: 'https://crests.football-data.org/PD.png',
      area: Area(
        id: 2088,
        name: 'Spain',
        code: 'ESP',
        flag: 'https://crests.football-data.org/760.svg',
      ),
      isFavorite: true,
    ),
    Competition(
      id: 2001,
      name: 'Champions League',
      code: 'CL',
      type: 'CUP',
      emblem: 'https://crests.football-data.org/CL.png',
      area: Area(
        id: 2077,
        name: 'Europe',
        code: 'EUR',
        flag: null,
      ),
      isFavorite: false,
    ),
  ];

  static final List<Competition> allLeagues = [
    Competition(
      id: 2002,
      name: 'Bundesliga',
      code: 'BL1',
      type: 'LEAGUE',
      emblem: 'https://crests.football-data.org/BL1.png',
      area: Area(
        id: 2088,
        name: 'Germany',
        code: 'DEU',
        flag: 'https://crests.football-data.org/759.svg',
      ),
      isFavorite: false,
    ),
    Competition(
      id: 2019,
      name: 'Serie A',
      code: 'SA',
      type: 'LEAGUE',
      emblem: 'https://crests.football-data.org/SA.png',
      area: Area(
        id: 2114,
        name: 'Italy',
        code: 'ITA',
        flag: 'https://crests.football-data.org/784.svg',
      ),
      isFavorite: false,
    ),
    Competition(
      id: 2015,
      name: 'Ligue 1',
      code: 'FL1',
      type: 'LEAGUE',
      emblem: 'https://crests.football-data.org/FL1.png',
      area: Area(
        id: 2081,
        name: 'France',
        code: 'FRA',
        flag: 'https://crests.football-data.org/773.svg',
      ),
      isFavorite: false,
    ),
    Competition(
      id: 2030,
      name: 'Saudi Pro League',
      code: 'SPL',
      type: 'LEAGUE',
      emblem: null,
      area: Area(
        id: 2094,
        name: 'Saudi Arabia',
        code: 'SAU',
        flag: 'https://crests.football-data.org/801.svg',
      ),
      isFavorite: true,
    ),
  ];

  static List<Competition> get allCompetitions {
    return [...popularLeagues, ...allLeagues];
  }
}
