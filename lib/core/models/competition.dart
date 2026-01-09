class Competition {
  final int id;
  final String name;
  final String code;
  final String type;
  final String? emblem;
  final Area? area;
  final Season? currentSeason;
  final bool isFavorite;

  Competition({
    required this.id,
    required this.name,
    required this.code,
    required this.type,
    this.emblem,
    this.area,
    this.currentSeason,
    this.isFavorite = false,
  });

  factory Competition.fromJson(Map<String, dynamic> json) {
    return Competition(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      type: json['type'],
      emblem: json['emblem'],
      area: json['area'] != null ? Area.fromJson(json['area']) : null,
      currentSeason: json['currentSeason'] != null 
          ? Season.fromJson(json['currentSeason']) 
          : null,
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'type': type,
      'emblem': emblem,
      'area': area?.toJson(),
      'currentSeason': currentSeason?.toJson(),
      'isFavorite': isFavorite,
    };
  }
}

class Area {
  final int id;
  final String name;
  final String? code;
  final String? flag;

  Area({
    required this.id,
    required this.name,
    this.code,
    this.flag,
  });

  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      flag: json['flag'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'flag': flag,
    };
  }
}

class Season {
  final int id;
  final String startDate;
  final String endDate;
  final int? currentMatchday;
  final String? winner;

  Season({
    required this.id,
    required this.startDate,
    required this.endDate,
    this.currentMatchday,
    this.winner,
  });

  factory Season.fromJson(Map<String, dynamic> json) {
    return Season(
      id: json['id'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      currentMatchday: json['currentMatchday'],
      winner: json['winner'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'startDate': startDate,
      'endDate': endDate,
      'currentMatchday': currentMatchday,
      'winner': winner,
    };
  }
}
