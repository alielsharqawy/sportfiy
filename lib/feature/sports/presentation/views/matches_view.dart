import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:score/feature/sports/presentation/logic/matches_cubit.dart';
import 'package:score/feature/sports/presentation/logic/matches_state.dart';
import 'package:score/feature/sports/presentation/widgets/match_card.dart';

class MatchesView extends StatelessWidget {
  final String category;
  final String title;

  const MatchesView({super.key, required this.category, required this.title});

  List<DateTime> _getAvailableDates(List<dynamic> allMatches) {
    final dates = <DateTime>{};
    final now = DateTime.now();

    // Add today and next 6 days
    for (int i = 0; i < 7; i++) {
      dates.add(DateTime(now.year, now.month, now.day).add(Duration(days: i)));
    }

    // Add dates from matches
    for (var match in allMatches) {
      final matchDate = match.dateTime;
      final dateOnly = DateTime(matchDate.year, matchDate.month, matchDate.day);
      if (dateOnly.isAfter(now.subtract(const Duration(days: 1)))) {
        dates.add(dateOnly);
      }
    }

    return dates.toList()..sort();
  }

  String _getDateLabel(DateTime date, DateTime today) {
    // Normalize dates to compare only day/month/year (ignore time)
    final dateOnly = DateTime(date.year, date.month, date.day);
    final todayOnly = DateTime(today.year, today.month, today.day);

    final difference = dateOnly.difference(todayOnly).inDays;

    if (difference == -1) {
      return 'Yesterday';
    } else if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Tomorrow';
    } else {
      return DateFormat('EEE d MMM').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: BlocBuilder<MatchesCubit, MatchesState>(
        builder: (context, state) {
          if (state is MatchesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is MatchesError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Error: ${state.message}',
                      style: TextStyle(fontSize: 16, color: Colors.red[700]),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<MatchesCubit>().getMatches();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is MatchesLoaded) {
            final availableDates = _getAvailableDates(state.matches);
            final today = DateTime.now();

            return Column(
              children: [
                // Simple Header
                Container(
                  width: double.infinity,
                  color: Colors.grey[900],
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          // Back Button
                          IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 22,
                            ),
                            onPressed: () => Navigator.of(context).pop(),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                          const SizedBox(width: 12),
                          // Title
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          // Refresh Button
                          IconButton(
                            icon: Icon(
                              Icons.refresh_rounded,
                              color: Colors.white.withOpacity(0.8),
                              size: 20,
                            ),
                            onPressed: () {
                              context.read<MatchesCubit>().getMatches();
                            },
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Simple Date Bar
                Container(
                  width: double.infinity,
                  color: Colors.grey[900],
                  child: SizedBox(
                    height: 48,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: availableDates.length,
                      itemBuilder: (context, index) {
                        final date = availableDates[index];
                        final isSelected =
                            state.selectedDate.year == date.year &&
                            state.selectedDate.month == date.month &&
                            state.selectedDate.day == date.day;
                        final dateLabel = _getDateLabel(date, today);

                        return GestureDetector(
                          onTap: () =>
                              context.read<MatchesCubit>().selectDate(date),
                          child: Container(
                            margin: EdgeInsets.only(
                              right: index < availableDates.length - 1 ? 16 : 0,
                            ),
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Text(
                              dateLabel,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.6),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Matches List
                Expanded(
                  child: state.filteredMatches.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.event_busy,
                                size: 56,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No matches on this date',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Try selecting another date',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: () async {
                            context.read<MatchesCubit>().getMatches();
                          },
                          child: ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: state.filteredMatches.length,
                            itemBuilder: (context, index) {
                              final match = state.filteredMatches[index];
                              return MatchCard(match: match);
                            },
                          ),
                        ),
                ),
              ],
            );
          }

          return const Center(child: Text('Welcome'));
        },
      ),
    );
  }
}
