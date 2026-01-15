import 'match_model.dart';
import 'source_model.dart';

class MatchDetailModel {
  final String id;
  final String title;
  final String category;
  final int date;
  final bool popular;
  final String poster;
  final TeamsModel teams;
  final List<SourceModel> sources;

  MatchDetailModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.popular,
    required this.poster,
    required this.teams,
    required this.sources,
  });

  factory MatchDetailModel.fromJson(Map<String, dynamic> json) {
    return MatchDetailModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? '',
      date: json['date'] as int? ?? 0,
      popular: json['popular'] as bool? ?? false,
      poster: json['poster'] as String? ?? '',
      teams: TeamsModel.fromJson(json['teams'] as Map<String, dynamic>),
      sources: (json['sources'] as List<dynamic>?)
              ?.map((item) => SourceModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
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
      'sources': sources.map((item) => item.toJson()).toList(),
    };
  }

  DateTime get dateTime => DateTime.fromMillisecondsSinceEpoch(date);

  bool get hasStreaming => sources.isNotEmpty;
}

