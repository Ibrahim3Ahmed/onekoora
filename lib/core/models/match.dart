/// Match status enum
enum MatchStatus {
  SCHEDULED,
  TIMED,
  IN_PLAY,
  PAUSED,
  FINISHED,
  SUSPENDED,
  POSTPONED,
  CANCELLED,
  AWARDED;

  static MatchStatus fromString(String status) {
    return MatchStatus.values.firstWhere(
      (e) => e.name == status,
      orElse: () => MatchStatus.SCHEDULED,
    );
  }

  bool get isLive => this == MatchStatus.IN_PLAY || this == MatchStatus.PAUSED;
  bool get isFinished => this == MatchStatus.FINISHED;
  bool get isScheduled => this == MatchStatus.SCHEDULED || this == MatchStatus.TIMED;
}

/// Enhanced Match model with full API support
class Match {
  final int id;
  final MatchStatus status;
  final DateTime utcDate;
  final int? matchday;
  final String? stage;
  final String? group;
  final Team homeTeam;
  final Team awayTeam;
  final Score? score;
  final Competition? competition;
  final Referee? referee;
  final String? venue;

  Match({
    required this.id,
    required this.status,
    required this.utcDate,
    this.matchday,
    this.stage,
    this.group,
    required this.homeTeam,
    required this.awayTeam,
    this.score,
    this.competition,
    this.referee,
    this.venue,
  });

  // Convenience getters
  bool get isLive => status.isLive;
  bool get isFinished => status.isFinished;
  bool get isScheduled => status.isScheduled;

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      id: json['id'] as int,
      status: MatchStatus.fromString(json['status'] as String),
      utcDate: DateTime.parse(json['utcDate'] as String),
      matchday: json['matchday'] as int?,
      stage: json['stage'] as String?,
      group: json['group'] as String?,
      homeTeam: Team.fromJson(json['homeTeam'] as Map<String, dynamic>),
      awayTeam: Team.fromJson(json['awayTeam'] as Map<String, dynamic>),
      score: json['score'] != null ? Score.fromJson(json['score'] as Map<String, dynamic>) : null,
      competition: json['competition'] != null 
          ? Competition.fromJson(json['competition'] as Map<String, dynamic>) 
          : null,
      referee: json['referees'] != null && (json['referees'] as List).isNotEmpty
          ? Referee.fromJson((json['referees'] as List).first as Map<String, dynamic>)
          : null,
      venue: json['venue'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status.name,
      'utcDate': utcDate.toIso8601String(),
      'matchday': matchday,
      'stage': stage,
      'group': group,
      'homeTeam': homeTeam.toJson(),
      'awayTeam': awayTeam.toJson(),
      'score': score?.toJson(),
      'competition': competition?.toJson(),
      'venue': venue,
    };
  }
}

/// Score breakdown
class Score {
  final String? winner;
  final String? duration;
  final ScoreDetail? fullTime;
  final ScoreDetail? halfTime;

  Score({
    this.winner,
    this.duration,
    this.fullTime,
    this.halfTime,
  });

  factory Score.fromJson(Map<String, dynamic> json) {
    return Score(
      winner: json['winner'] as String?,
      duration: json['duration'] as String?,
      fullTime: json['fullTime'] != null 
          ? ScoreDetail.fromJson(json['fullTime'] as Map<String, dynamic>) 
          : null,
      halfTime: json['halfTime'] != null 
          ? ScoreDetail.fromJson(json['halfTime'] as Map<String, dynamic>) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'winner': winner,
      'duration': duration,
      'fullTime': fullTime?.toJson(),
      'halfTime': halfTime?.toJson(),
    };
  }
}

class ScoreDetail {
  final int? home;
  final int? away;

  ScoreDetail({this.home, this.away});

  factory ScoreDetail.fromJson(Map<String, dynamic> json) {
    return ScoreDetail(
      home: json['home'] as int?,
      away: json['away'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'home': home,
      'away': away,
    };
  }
}

/// Referee information
class Referee {
  final int? id;
  final String name;
  final String? nationality;

  Referee({
    this.id,
    required this.name,
    this.nationality,
  });

  factory Referee.fromJson(Map<String, dynamic> json) {
    return Referee(
      id: json['id'] as int?,
      name: json['name'] as String,
      nationality: json['nationality'] as String?,
    );
  }
}

/// Team reference (used in matches)
class Team {
  final int id;
  final String name;
  final String? shortName;
  final String? tla;
  final String? crest;

  Team({
    required this.id,
    required this.name,
    this.shortName,
    this.tla,
    this.crest,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] as int,
      name: json['name'] as String,
      shortName: json['shortName'] as String?,
      tla: json['tla'] as String?,
      crest: json['crest'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'shortName': shortName,
      'tla': tla,
      'crest': crest,
    };
  }
}

/// Competition reference
class Competition {
  final int id;
  final String name;
  final String? code;
  final String? type;
  final String? emblem;

  Competition({
    required this.id,
    required this.name,
    this.code,
    this.type,
    this.emblem,
  });

  factory Competition.fromJson(Map<String, dynamic> json) {
    return Competition(
      id: json['id'] as int,
      name: json['name'] as String,
      code: json['code'] as String?,
      type: json['type'] as String?,
      emblem: json['emblem'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'type': type,
      'emblem': emblem,
    };
  }
}
