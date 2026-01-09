class Standing {
  final String stage;
  final String type;
  final String? group;
  final List<TableEntry> table;

  Standing({
    required this.stage,
    required this.type,
    this.group,
    required this.table,
  });

  factory Standing.fromJson(Map<String, dynamic> json) {
    return Standing(
      stage: json['stage'],
      type: json['type'],
      group: json['group'],
      table: (json['table'] as List)
          .map((entry) => TableEntry.fromJson(entry))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'type': type,
      'group': group,
      'table': table.map((e) => e.toJson()).toList(),
    };
  }
}

class TableEntry {
  final int position;
  final StandingTeam team;
  final int playedGames;
  final String? form;
  final int won;
  final int draw;
  final int lost;
  final int points;
  final int goalsFor;
  final int goalsAgainst;
  final int goalDifference;

  TableEntry({
    required this.position,
    required this.team,
    required this.playedGames,
    this.form,
    required this.won,
    required this.draw,
    required this.lost,
    required this.points,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.goalDifference,
  });

  factory TableEntry.fromJson(Map<String, dynamic> json) {
    return TableEntry(
      position: json['position'],
      team: StandingTeam.fromJson(json['team']),
      playedGames: json['playedGames'],
      form: json['form'],
      won: json['won'],
      draw: json['draw'],
      lost: json['lost'],
      points: json['points'],
      goalsFor: json['goalsFor'],
      goalsAgainst: json['goalsAgainst'],
      goalDifference: json['goalDifference'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'position': position,
      'team': team.toJson(),
      'playedGames': playedGames,
      'form': form,
      'won': won,
      'draw': draw,
      'lost': lost,
      'points': points,
      'goalsFor': goalsFor,
      'goalsAgainst': goalsAgainst,
      'goalDifference': goalDifference,
    };
  }
}

class StandingTeam {
  final int id;
  final String name;
  final String shortName;
  final String tla;
  final String? crest;

  StandingTeam({
    required this.id,
    required this.name,
    required this.shortName,
    required this.tla,
    this.crest,
  });

  factory StandingTeam.fromJson(Map<String, dynamic> json) {
    return StandingTeam(
      id: json['id'],
      name: json['name'],
      shortName: json['shortName'],
      tla: json['tla'],
      crest: json['crest'],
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
