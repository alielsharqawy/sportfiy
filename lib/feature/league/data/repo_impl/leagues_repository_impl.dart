import 'package:score/core/error/failure.dart';
import 'package:score/feature/league/data/data_source/leagues_remote_data_source.dart';
import 'package:score/feature/league/data/models/league_model.dart';
import 'package:score/feature/league/data/models/table_response_model.dart';
import 'package:score/feature/league/domain/repo/leagues_repository.dart';

class LeaguesRepositoryImpl implements LeaguesRepository {
  final LeaguesRemoteDataSource remoteDataSource;

  LeaguesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<LeagueModel>> getLeagues() async {
    try {
      final response = await remoteDataSource.getLeagues();
      return response.data;
    } on Failure catch (failure) {
      throw failure;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }

  @override
  Future<TableResponseModel> getLeagueTable(String leagueId) async {
    try {
      return await remoteDataSource.getLeagueTable(leagueId);
    } on Failure catch (failure) {
      throw failure;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

