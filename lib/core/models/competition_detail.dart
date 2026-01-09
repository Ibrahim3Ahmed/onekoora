/// Enhanced Competition model with full API support
class CompetitionDetail {
  final int id;
  final String name;
  final String code;
  final String type;
  final String? emblem;
  final Area area;
  final Season? currentSeason;
  final List<Season>? seasons;
  final int? numberOfAvailableSeasons;
  final DateTime? lastUpdated;

  CompetitionDetail({
    required this.id,
    required this.name,
    required this.code,
    required this.type,
    this.emblem,
    required this.area,
    this.currentSeason,
    this.seasons,
    this.numberOfAvailableSeasons,
    this.lastUpdated,
  });

  factory CompetitionDetail.fromJson(Map<String, dynamic> json) {
    return CompetitionDetail(
      id: json['id'] as int,
      name: json['name'] as String,
      code: json['code'] as String,
      type: json['type'] as String,
      emblem: json['emblem'] as String?,
      area: Area.fromJson(json['area'] as Map<String, dynamic>),
      currentSeason: json['currentSeason'] != null
          ? Season.fromJson(json['currentSeason'] as Map<String, dynamic>)
          : null,
      seasons: json['seasons'] != null
          ? (json['seasons'] as List)
              .map((s) => Season.fromJson(s as Map<String, dynamic>))
              .toList()
          : null,
      numberOfAvailableSeasons: json['numberOfAvailableSeasons'] as int?,
      lastUpdated: json['lastUpdated'] != null
          ? DateTime.parse(json['lastUpdated'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'type': type,
      'emblem': emblem,
      'area': area.toJson(),
      'currentSeason': currentSeason?.toJson(),
      'seasons': seasons?.map((s) => s.toJson()).toList(),
      'numberOfAvailableSeasons': numberOfAvailableSeasons,
      'lastUpdated': lastUpdated?.toIso8601String(),
    };
  }
}

class Area {
  final int? id;
  final String name;
  final String? code;
  final String? flag;

  Area({
    this.id,
    required this.name,
    this.code,
    this.flag,
  });

  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(
      id: json['id'] as int?,
      name: json['name'] as String,
      code: json['code'] as String?,
      flag: json['flag'] as String?,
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
  final int? id;
  final DateTime? startDate;
  final DateTime? endDate;
  final int? currentMatchday;
  final String? winner;

  Season({
    this.id,
    this.startDate,
    this.endDate,
    this.currentMatchday,
    this.winner,
  });

  factory Season.fromJson(Map<String, dynamic> json) {
    return Season(
      id: json['id'] as int?,
      startDate: json['startDate'] != null
          ? DateTime.parse(json['startDate'] as String)
          : null,
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'] as String)
          : null,
      currentMatchday: json['currentMatchday'] as int?,
      winner: json['winner']?['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'currentMatchday': currentMatchday,
      'winner': winner,
    };
  }
}
