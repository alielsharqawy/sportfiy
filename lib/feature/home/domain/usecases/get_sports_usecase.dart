import 'package:score/core/error/failure.dart';
import 'package:score/feature/home/data/models/sport_model.dart';
import 'package:score/feature/home/domain/repo/sports_repository.dart';

class GetSportsUseCase {
  final SportsRepository sportsRepository;

  GetSportsUseCase({required this.sportsRepository});

  Future<List<SportModel>> call() async {
    try {
      return await sportsRepository.getSports();
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure(message: e.toString());
    }
  }
}

