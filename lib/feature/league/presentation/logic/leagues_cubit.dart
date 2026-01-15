import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:score/core/error/failure.dart';
import 'package:score/feature/league/domain/usecases/get_leagues_usecase.dart';
import 'package:score/feature/league/presentation/logic/leagues_state.dart';

class LeaguesCubit extends Cubit<LeaguesState> {
  final GetLeaguesUseCase getLeaguesUseCase;

  LeaguesCubit({required this.getLeaguesUseCase}) : super(LeaguesInitial());

  Future<void> getLeagues() async {
    emit(LeaguesLoading());

    try {
      final leagues = await getLeaguesUseCase();
      emit(LeaguesLoaded(leagues));
    } on Failure catch (failure) {
      emit(LeaguesError(failure.message));
    } catch (e) {
      emit(LeaguesError(e.toString()));
    }
  }
}

