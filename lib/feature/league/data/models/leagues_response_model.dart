import 'league_model.dart';

class LeaguesResponseModel {
  final bool success;
  final List<LeagueModel> data;

  LeaguesResponseModel({
    required this.success,
    required this.data,
  });

  factory LeaguesResponseModel.fromJson(Map<String, dynamic> json) {
    return LeaguesResponseModel(
      success: json['success'] as bool? ?? false,
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => LeagueModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.map((item) => item.toJson()).toList(),
    };
  }
}

