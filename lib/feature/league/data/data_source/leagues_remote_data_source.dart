import 'package:score/core/constant/app_strings.dart';
import 'package:score/core/network/api_consumer.dart';
import 'package:score/feature/league/data/models/leagues_response_model.dart';
import 'package:score/feature/league/data/models/table_response_model.dart';

abstract class LeaguesRemoteDataSource {
  Future<LeaguesResponseModel> getLeagues();
  Future<TableResponseModel> getLeagueTable(String leagueId);
}

class LeaguesRemoteDataSourceImpl implements LeaguesRemoteDataSource {
  final ApiConsumer apiConsumer;

  LeaguesRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<LeaguesResponseModel> getLeagues() async {
    final result = await apiConsumer.get<LeaguesResponseModel>(
      path: AppStrings.matches,
      queryParameters: {
        'data': AppStrings.resultsQuery,
        AppStrings.categoryQuery: AppStrings.leaguesQuery,
      },
      parser: (json) => LeaguesResponseModel.fromJson(json),
    );

    return result.fold(
      onSuccess: (data) => data,
      onFailure: (failure) => throw failure,
    );
  }

  @override
  Future<TableResponseModel> getLeagueTable(String leagueId) async {
    final result = await apiConsumer.get<TableResponseModel>(
      path: AppStrings.matches,
      queryParameters: {
        'data': AppStrings.resultsQuery,
        AppStrings.categoryQuery: AppStrings.tablesQuery,
        AppStrings.leagueQuery: leagueId,
      },
      parser: (json) => TableResponseModel.fromJson(json),
    );

    return result.fold(
      onSuccess: (data) => data,
      onFailure: (failure) => throw failure,
    );
  }
}

