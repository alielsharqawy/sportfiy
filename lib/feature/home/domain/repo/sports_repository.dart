import 'package:score/feature/home/data/models/sport_model.dart';

abstract class SportsRepository {
  Future<List<SportModel>> getSports();
}

