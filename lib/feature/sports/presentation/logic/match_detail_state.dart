import 'package:score/feature/sports/data/models/match_detail_model.dart';

abstract class MatchDetailState {}

class MatchDetailInitial extends MatchDetailState {}

class MatchDetailLoading extends MatchDetailState {}

class MatchDetailLoaded extends MatchDetailState {
  final MatchDetailModel matchDetail;

  MatchDetailLoaded(this.matchDetail);
}

class MatchDetailError extends MatchDetailState {
  final String message;

  MatchDetailError(this.message);
}

