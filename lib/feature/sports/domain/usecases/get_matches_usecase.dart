import 'package:score/core/error/failure.dart';
import 'package:score/feature/sports/data/models/match_model.dart';
import 'package:score/feature/sports/domain/repo/matches_repository.dart';

class GetMatchesUseCase {
  final MatchesRepository matchesRepository;

  GetMatchesUseCase({required this.matchesRepository});

  Future<List<MatchModel>> call(String category) async {
    try {
      return await matchesRepository.getMatches(category);
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

