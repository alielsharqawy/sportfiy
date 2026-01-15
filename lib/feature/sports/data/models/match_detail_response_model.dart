import 'match_detail_model.dart';

class MatchDetailResponseModel {
  final bool success;
  final MatchDetailModel data;

  MatchDetailResponseModel({
    required this.success,
    required this.data,
  });

  factory MatchDetailResponseModel.fromJson(Map<String, dynamic> json) {
    return MatchDetailResponseModel(
      success: json['success'] as bool? ?? false,
      data: MatchDetailModel.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.toJson(),
    };
  }
}

