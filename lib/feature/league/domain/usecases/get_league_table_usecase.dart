import 'package:score/core/error/failure.dart';
import 'package:score/feature/league/data/models/table_response_model.dart';
import 'package:score/feature/league/domain/repo/leagues_repository.dart';

class GetLeagueTableUseCase {
  final LeaguesRepository leaguesRepository;

  GetLeagueTableUseCase({required this.leaguesRepository});

  Future<TableResponseModel> call(String leagueId) async {
    try {
      return await leaguesRepository.getLeagueTable(leagueId);
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

