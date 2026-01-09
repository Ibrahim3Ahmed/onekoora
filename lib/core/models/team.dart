class Team {
  final int id;
  final String name;
  final String shortName;
  final String tla;
  final String? crest;
  final String? address;
  final String? website;
  final int? founded;
  final String? clubColors;
  final String? venue;
  final List<Player>? squad;

  Team({
    required this.id,
    required this.name,
    required this.shortName,
    required this.tla,
    this.crest,
    this.address,
    this.website,
    this.founded,
    this.clubColors,
    this.venue,
    this.squad,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'],
      name: json['name'],
      shortName: json['shortName'],
      tla: json['tla'],
      crest: json['crest'],
      address: json['address'],
      website: json['website'],
      founded: json['founded'],
      clubColors: json['clubColors'],
      venue: json['venue'],
      squad: json['squad'] != null
          ? (json['squad'] as List).map((p) => Player.fromJson(p)).toList()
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
      'squad': squad?.map((p) => p.toJson()).toList(),
    };
  }
}

class Player {
  final int id;
  final String name;
  final String position;
  final String? dateOfBirth;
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
      id: json['id'],
      name: json['name'],
      position: json['position'],
      dateOfBirth: json['dateOfBirth'],
      nationality: json['nationality'],
      shirtNumber: json['shirtNumber'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'dateOfBirth': dateOfBirth,
      'nationality': nationality,
      'shirtNumber': shirtNumber,
    };
  }

  int? get age {
    if (dateOfBirth == null) return null;
    final birthDate = DateTime.parse(dateOfBirth!);
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }
}
