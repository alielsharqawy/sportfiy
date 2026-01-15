import 'package:score/core/error/failure.dart';
import 'package:score/feature/sports/data/data_source/matches_remote_data_source.dart';
import 'package:score/feature/sports/data/models/match_detail_model.dart';
import 'package:score/feature/sports/data/models/match_model.dart';
import 'package:score/feature/sports/domain/repo/matches_repository.dart';

class MatchesRepositoryImpl implements MatchesRepository {
  final MatchesRemoteDataSource remoteDataSource;

  MatchesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<MatchModel>> getMatches(String category) async {
    try {
      final response = await remoteDataSource.getMatches(category);
      return response.data;
    } on Failure catch (failure) {
      throw failure;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }

  @override
  Future<MatchDetailModel> getMatchDetail(String category, String id) async {
    try {
      final response = await remoteDataSource.getMatchDetail(category, id);
      return response.data;
    } on Failure catch (failure) {
      throw failure;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

