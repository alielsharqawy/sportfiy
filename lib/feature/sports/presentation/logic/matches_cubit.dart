import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:score/core/error/failure.dart';
import 'package:score/feature/sports/domain/usecases/get_matches_usecase.dart';
import 'package:score/feature/sports/presentation/logic/matches_state.dart';

class MatchesCubit extends Cubit<MatchesState> {
  final GetMatchesUseCase getMatchesUseCase;
  final String category;

  MatchesCubit({
    required this.getMatchesUseCase,
    required this.category,
  }) : super(MatchesInitial());

  Future<void> getMatches() async {
    emit(MatchesLoading());

    try {
      final matches = await getMatchesUseCase(category);
      
      // Set initial selected date to today or first match date
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      DateTime initialDate = today;
      
      if (matches.any((match) {
        final matchDate = DateTime(
          match.dateTime.year,
          match.dateTime.month,
          match.dateTime.day,
        );
        return matchDate == today;
      })) {
        initialDate = today;
      } else if (matches.isNotEmpty) {
        matches.sort((a, b) => a.dateTime.compareTo(b.dateTime));
        final firstMatch = matches.first;
        initialDate = DateTime(
          firstMatch.dateTime.year,
          firstMatch.dateTime.month,
          firstMatch.dateTime.day,
        );
      }
      
      emit(MatchesLoaded(matches, selectedDate: initialDate));
    } on Failure catch (failure) {
      emit(MatchesError(failure.message));
    } catch (e) {
      emit(MatchesError(e.toString()));
    }
  }

  void selectDate(DateTime date) {
    if (state is MatchesLoaded) {
      final currentState = state as MatchesLoaded;
      emit(currentState.copyWith(selectedDate: date));
    }
  }
}

