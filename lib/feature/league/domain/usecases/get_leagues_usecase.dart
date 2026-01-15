import 'package:score/core/error/failure.dart';
import 'package:score/feature/league/data/models/league_model.dart';
import 'package:score/feature/league/domain/repo/leagues_repository.dart';

class GetLeaguesUseCase {
  final LeaguesRepository leaguesRepository;

  GetLeaguesUseCase({required this.leaguesRepository});

  Future<List<LeagueModel>> call() async {
    try {
      return await leaguesRepository.getLeagues();
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

