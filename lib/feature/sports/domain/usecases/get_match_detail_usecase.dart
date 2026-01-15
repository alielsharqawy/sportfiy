import 'package:score/core/error/failure.dart';
import 'package:score/feature/sports/data/models/match_detail_model.dart';
import 'package:score/feature/sports/domain/repo/matches_repository.dart';

class GetMatchDetailUseCase {
  final MatchesRepository matchesRepository;

  GetMatchDetailUseCase({required this.matchesRepository});

  Future<MatchDetailModel> call(String category, String id) async {
    try {
      return await matchesRepository.getMatchDetail(category, id);
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

