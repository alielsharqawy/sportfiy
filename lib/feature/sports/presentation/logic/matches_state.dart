import 'package:score/feature/sports/data/models/match_model.dart';

abstract class MatchesState {}

class MatchesInitial extends MatchesState {}

class MatchesLoading extends MatchesState {}

class MatchesLoaded extends MatchesState {
  final List<MatchModel> matches;
  final DateTime selectedDate;

  MatchesLoaded(this.matches, {DateTime? selectedDate})
      : selectedDate = selectedDate ?? DateTime.now();

  MatchesLoaded copyWith({
    List<MatchModel>? matches,
    DateTime? selectedDate,
  }) {
    return MatchesLoaded(
      matches ?? this.matches,
      selectedDate: selectedDate ?? this.selectedDate,
    );
  }

  List<MatchModel> get filteredMatches {
    final startOfDay = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
    );
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return matches.where((match) {
      final matchDate = match.dateTime;
      return matchDate.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
          matchDate.isBefore(endOfDay);
    }).toList();
  }
}

class MatchesError extends MatchesState {
  final String message;

  MatchesError(this.message);
}

