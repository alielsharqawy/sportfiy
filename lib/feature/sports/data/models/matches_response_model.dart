import 'match_model.dart';

class MatchesResponseModel {
  final bool success;
  final List<MatchModel> data;

  MatchesResponseModel({
    required this.success,
    required this.data,
  });

  factory MatchesResponseModel.fromJson(Map<String, dynamic> json) {
    return MatchesResponseModel(
      success: json['success'] as bool? ?? false,
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => MatchModel.fromJson(item as Map<String, dynamic>))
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

