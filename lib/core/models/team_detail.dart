/// Full Team model with complete details
class TeamDetail {
  final int id;
  final String name;
  final String? shortName;
  final String? tla;
  final String? crest;
  final String? address;
  final String? website;
  final int? founded;
  final String? clubColors;
  final String? venue;
  final Coach? coach;
  final List<Player>? squad;
  final DateTime? lastUpdated;

  TeamDetail({
    required this.id,
    required this.name,
    this.shortName,
    this.tla,
    this.crest,
    this.address,
    this.website,
    this.founded,
    this.clubColors,
    this.venue,
    this.coach,
    this.squad,
    this.lastUpdated,
  });

  factory TeamDetail.fromJson(Map<String, dynamic> json) {
    return TeamDetail(
      id: json['id'] as int,
      name: json['name'] as String,
      shortName: json['shortName'] as String?,
      tla: json['tla'] as String?,
      crest: json['crest'] as String?,
      address: json['address'] as String?,
      website: json['website'] as String?,
      founded: json['founded'] as int?,
      clubColors: json['clubColors'] as String?,
      venue: json['venue'] as String?,
      coach: json['coach'] != null
          ? Coach.fromJson(json['coach'] as Map<String, dynamic>)
          : null,
      squad: json['squad'] != null
          ? (json['squad'] as List)
              .map((p) => Player.fromJson(p as Map<String, dynamic>))
              .toList()
          : null,
      lastUpdated: json['lastUpdated'] != null
          ? DateTime.parse(json['lastUpdated'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'shortName': shortName,
      'tla': tla,
      'crest': crest,
      'address': address,
      'website': website,
      'founded': founded,
      'clubColors': clubColors,
      'venue': venue,
      'coach': coach?.toJson(),
      'squad': squad?.map((p) => p.toJson()).toList(),
      'lastUpdated': lastUpdated?.toIso8601String(),
    };
  }
}

/// Coach model
class Coach {
  final int? id;
  final String name;
  final String? nationality;
  final DateTime? dateOfBirth;

  Coach({
    this.id,
    required this.name,
    this.nationality,
    this.dateOfBirth,
  });

  factory Coach.fromJson(Map<String, dynamic> json) {
    return Coach(
      id: json['id'] as int?,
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

/// Player position enum
enum PlayerPosition {
  Goalkeeper,
  Defence,
  Midfield,
  Offence;

  static PlayerPosition fromString(String position) {
    return PlayerPosition.values.firstWhere(
      (e) => e.name == position,
      orElse: () => PlayerPosition.Midfield,
    );
  }
}

/// Player model
class Player {
  final int id;
  final String name;
  final PlayerPosition position;
  final DateTime? dateOfBirth;
  final String? nationality;
  final int? shirtNumber;

  Player({
    required this.id,
    required this.name,
    required this.position,
    this.dateOfBirth,
    this.nationality,
    this.shirtNumber,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'] as int,
      name: json['name'] as String,
      position: PlayerPosition.fromString(json['position'] as String),
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'] as String)
          : null,
      nationality: json['nationality'] as String?,
      shirtNumber: json['shirtNumber'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position.name,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'nationality': nationality,
      'shirtNumber': shirtNumber,
    };
  }
}
