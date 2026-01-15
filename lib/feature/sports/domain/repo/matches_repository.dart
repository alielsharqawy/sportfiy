import 'package:score/feature/sports/data/models/match_detail_model.dart';
import 'package:score/feature/sports/data/models/match_model.dart';

abstract class MatchesRepository {
  Future<List<MatchModel>> getMatches(String category);
  Future<MatchDetailModel> getMatchDetail(String category, String id);
}

