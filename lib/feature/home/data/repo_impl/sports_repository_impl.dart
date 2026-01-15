import 'package:score/core/error/failure.dart';
import 'package:score/feature/home/data/data_source/sports_remote_data_source.dart';
import 'package:score/feature/home/data/models/sport_model.dart';
import 'package:score/feature/home/domain/repo/sports_repository.dart';

class SportsRepositoryImpl implements SportsRepository {
  final SportsRemoteDataSource remoteDataSource;

  SportsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SportModel>> getSports() async {
    try {
      final response = await remoteDataSource.getSports();
      return response.data;
    } on Failure catch (failure) {
      throw failure;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

