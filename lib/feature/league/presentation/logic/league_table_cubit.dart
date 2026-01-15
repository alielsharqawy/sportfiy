import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:score/core/error/failure.dart';
import 'package:score/feature/league/domain/usecases/get_league_table_usecase.dart';
import 'package:score/feature/league/presentation/logic/league_table_state.dart';

class LeagueTableCubit extends Cubit<LeagueTableState> {
  final GetLeagueTableUseCase getLeagueTableUseCase;
  final String leagueId;

  LeagueTableCubit({
    required this.getLeagueTableUseCase,
    required this.leagueId,
  }) : super(LeagueTableInitial());

  Future<void> getLeagueTable() async {
    emit(LeagueTableLoading());

    try {
      final tableData = await getLeagueTableUseCase(leagueId);
      emit(LeagueTableLoaded(tableData));
    } on Failure catch (failure) {
      emit(LeagueTableError(failure.message));
    } catch (e) {
      emit(LeagueTableError(e.toString()));
    }
  }
}

