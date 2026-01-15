import 'package:score/core/constant/app_strings.dart';
import 'package:score/core/network/api_consumer.dart';
import 'package:score/feature/sports/data/models/match_detail_response_model.dart';
import 'package:score/feature/sports/data/models/matches_response_model.dart';

abstract class MatchesRemoteDataSource {
  Future<MatchesResponseModel> getMatches(String category);
  Future<MatchDetailResponseModel> getMatchDetail(String category, String id);
}

class MatchesRemoteDataSourceImpl implements MatchesRemoteDataSource {
  final ApiConsumer apiConsumer;

  MatchesRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<MatchesResponseModel> getMatches(String category) async {
    final result = await apiConsumer.get<MatchesResponseModel>(
      path: AppStrings.matches,
      queryParameters: {
        'data': AppStrings.matchesQuery,
        'category': category,
      },
      parser: (json) => MatchesResponseModel.fromJson(json),
    );

    return result.fold(
      onSuccess: (data) => data,
      onFailure: (failure) => throw failure,
    );
  }

  @override
  Future<MatchDetailResponseModel> getMatchDetail(
      String category, String id) async {
    final result = await apiConsumer.get<MatchDetailResponseModel>(
      path: AppStrings.matches,
      queryParameters: {
        'data': AppStrings.detailQuery,
        AppStrings.categoryQuery: category,
        AppStrings.idQuery: id,
      },
      parser: (json) => MatchDetailResponseModel.fromJson(json),
    );

    return result.fold(
      onSuccess: (data) => data,
      onFailure: (failure) => throw failure,
    );
  }
}

