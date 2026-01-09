/// Top Scorer model
class Scorer {
  final PlayerReference player;
  final TeamReference team;
  final int goals;
  final int? assists;
  final int? penalties;

  Scorer({
    required this.player,
    required this.team,
    required this.goals,
    this.assists,
    this.penalties,
  });

  factory Scorer.fromJson(Map<String, dynamic> json) {
    return Scorer(
      player: PlayerReference.fromJson(json['player'] as Map<String, dynamic>),
      team: TeamReference.fromJson(json['team'] as Map<String, dynamic>),
      goals: json['goals'] as int? ?? 0,
      assists: json['assists'] as int?,
      penalties: json['penalties'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'player': player.toJson(),
      'team': team.toJson(),
      'goals': goals,
      'assists': assists,
      'penalties': penalties,
    };
  }
}

/// Player reference in scorers
class PlayerReference {
  final int id;
  final String name;
  final String? nationality;
  final DateTime? dateOfBirth;

  PlayerReference({
    required this.id,
    required this.name,
    this.nationality,
    this.dateOfBirth,
  });

  factory PlayerReference.fromJson(Map<String, dynamic> json) {
    return PlayerReference(
      id: json['id'] as int,
      name: json['name'] as String,
      nationality: json['nationality'] as String?,
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nationality': nationality,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
    };
  }
}

/// Team reference in scorers
class TeamReference {
  final int id;
  final String name;
  final String? shortName;
  final String? tla;
  final String? crest;

  TeamReference({
    required this.id,
    required this.name,
    this.shortName,
    this.tla,
    this.crest,
  });

  factory TeamReference.fromJson(Map<String, dynamic> json) {
    return TeamReference(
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
