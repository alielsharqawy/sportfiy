import 'package:score/feature/league/data/models/league_model.dart';
import 'package:score/feature/league/data/models/table_response_model.dart';

abstract class LeaguesRepository {
  Future<List<LeagueModel>> getLeagues();
  Future<TableResponseModel> getLeagueTable(String leagueId);
}

