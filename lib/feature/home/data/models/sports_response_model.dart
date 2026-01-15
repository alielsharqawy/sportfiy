import 'sport_model.dart';

class SportsResponseModel {
  final bool success;
  final List<SportModel> data;

  SportsResponseModel({required this.success, required this.data});

  factory SportsResponseModel.fromJson(Map<String, dynamic> json) {
    return SportsResponseModel(
      success: json['success'] as bool? ?? false,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((item) => SportModel.fromJson(item as Map<String, dynamic>))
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
