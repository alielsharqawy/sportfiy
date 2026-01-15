import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:score/core/error/failure.dart';
import 'package:score/feature/sports/domain/usecases/get_match_detail_usecase.dart';
import 'package:score/feature/sports/presentation/logic/match_detail_state.dart';

class MatchDetailCubit extends Cubit<MatchDetailState> {
  final GetMatchDetailUseCase getMatchDetailUseCase;
  final String category;
  final String matchId;

  MatchDetailCubit({
    required this.getMatchDetailUseCase,
    required this.category,
    required this.matchId,
  }) : super(MatchDetailInitial());

  Future<void> getMatchDetail() async {
    emit(MatchDetailLoading());

    try {
      final matchDetail =
          await getMatchDetailUseCase(category, matchId);
      emit(MatchDetailLoaded(matchDetail));
    } on Failure catch (failure) {
      emit(MatchDetailError(failure.message));
    } catch (e) {
      emit(MatchDetailError(e.toString()));
    }
  }
}

