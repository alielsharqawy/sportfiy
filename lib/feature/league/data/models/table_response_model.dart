import 'table_entry_model.dart';

class StandingModel {
  final String stage;
  final String type;
  final String? group;
  final List<TableEntryModel> table;

  StandingModel({
    required this.stage,
    required this.type,
    this.group,
    required this.table,
  });

  factory StandingModel.fromJson(Map<String, dynamic> json) {
    return StandingModel(
      stage: json['stage'] as String? ?? '',
      type: json['type'] as String? ?? '',
      group: json['group'] as String?,
      table: (json['table'] as List<dynamic>?)
              ?.map((item) => TableEntryModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stage': stage,
      'type': type,
      'group': group,
      'table': table.map((item) => item.toJson()).toList(),
    };
  }
}

class CompetitionModel {
  final int id;
  final String name;
  final String code;
  final String type;
  final String emblem;

  CompetitionModel({
    required this.id,
    required this.name,
    required this.code,
    required this.type,
    required this.emblem,
  });

  factory CompetitionModel.fromJson(Map<String, dynamic> json) {
    return CompetitionModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      code: json['code'] as String? ?? '',
      type: json['type'] as String? ?? '',
      emblem: json['emblem'] as String? ?? '',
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

class SeasonModel {
  final int id;
  final String startDate;
  final String endDate;
  final int? currentMatchday;
  final dynamic winner;

  SeasonModel({
    required this.id,
    required this.startDate,
    required this.endDate,
    this.currentMatchday,
    this.winner,
  });

  factory SeasonModel.fromJson(Map<String, dynamic> json) {
    return SeasonModel(
      id: json['id'] as int? ?? 0,
      startDate: json['startDate'] as String? ?? '',
      endDate: json['endDate'] as String? ?? '',
      currentMatchday: json['currentMatchday'] as int?,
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

class TableResponseModel {
  final bool success;
  final CompetitionModel competition;
  final SeasonModel season;
  final List<StandingModel> standings;
  final String? lastUpdated;

  TableResponseModel({
    required this.success,
    required this.competition,
    required this.season,
    required this.standings,
    this.lastUpdated,
  });

  factory TableResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return TableResponseModel(
      success: json['success'] as bool? ?? false,
      competition: CompetitionModel.fromJson(
        data['competition'] as Map<String, dynamic>,
      ),
      season: SeasonModel.fromJson(
        data['season'] as Map<String, dynamic>,
      ),
      standings: (data['standings'] as List<dynamic>?)
              ?.map((item) => StandingModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      lastUpdated: data['last_updated'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': {
        'competition': competition.toJson(),
        'season': season.toJson(),
        'standings': standings.map((item) => item.toJson()).toList(),
        'last_updated': lastUpdated,
      },
    };
  }
}

