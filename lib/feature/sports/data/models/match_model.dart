import 'team_model.dart';

class MatchModel {
  final String id;
  final String title;
  final String category;
  final int date;
  final bool popular;
  final String poster;
  final TeamsModel teams;

  MatchModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.popular,
    required this.poster,
    required this.teams,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? '',
      date: json['date'] as int? ?? 0,
      popular: json['popular'] as bool? ?? false,
      poster: json['poster'] as String? ?? '',
      teams: TeamsModel.fromJson(json['teams'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'date': date,
      'popular': popular,
      'poster': poster,
      'teams': teams.toJson(),
    };
  }

  DateTime get dateTime => DateTime.fromMillisecondsSinceEpoch(date);
}

class TeamsModel {
  final TeamModel home;
  final TeamModel away;

  TeamsModel({
    required this.home,
    required this.away,
  });

  factory TeamsModel.fromJson(Map<String, dynamic> json) {
    return TeamsModel(
      home: TeamModel.fromJson(json['home'] as Map<String, dynamic>),
      away: TeamModel.fromJson(json['away'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'home': home.toJson(),
      'away': away.toJson(),
    };
  }
}

