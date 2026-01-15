import 'package:score/core/constant/app_strings.dart';
import 'package:score/core/network/api_consumer.dart';
import 'package:score/feature/home/data/models/sports_response_model.dart';

abstract class SportsRemoteDataSource {
  Future<SportsResponseModel> getSports();
}

class SportsRemoteDataSourceImpl implements SportsRemoteDataSource {
  final ApiConsumer apiConsumer;

  SportsRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<SportsResponseModel> getSports() async {
    final result = await apiConsumer.get<SportsResponseModel>(
      path: AppStrings.sports,
      queryParameters: {'data': AppStrings.sportsQuery},
      parser: (json) => SportsResponseModel.fromJson(json),
    );

    return result.fold(
      onSuccess: (data) => data,
      onFailure: (failure) => throw failure,
    );
  }
}

