import 'package:score/feature/league/data/models/league_model.dart';

abstract class LeaguesState {}

class LeaguesInitial extends LeaguesState {}

class LeaguesLoading extends LeaguesState {}

class LeaguesLoaded extends LeaguesState {
  final List<LeagueModel> leagues;

  LeaguesLoaded(this.leagues);
}

class LeaguesError extends LeaguesState {
  final String message;

  LeaguesError(this.message);
}

