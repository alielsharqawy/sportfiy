import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateBar extends StatelessWidget {
  final DateTime selectedDate;
  final List<dynamic> allMatches;
  final Function(DateTime) onDateSelected;

  const DateBar({
    super.key,
    required this.selectedDate,
    required this.allMatches,
    required this.onDateSelected,
  });

  List<DateTime> _getAvailableDates() {
    final dates = <DateTime>{};
    final now = DateTime.now();

    // Add today and next 6 days
    for (int i = 0; i < 7; i++) {
      dates.add(DateTime(now.year, now.month, now.day).add(Duration(days: i)));
    }

    // Add dates from matches
    for (var match in allMatches) {
      final matchDate = match.dateTime;
      final dateOnly = DateTime(
        matchDate.year,
        matchDate.month,
        matchDate.day,
      );
      if (dateOnly.isAfter(now.subtract(const Duration(days: 1)))) {
        dates.add(dateOnly);
      }
    }

    return dates.toList()..sort();
  }

  bool _hasMatchesOnDate(DateTime date) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return allMatches.any((match) {
      final matchDate = match.dateTime;
      return matchDate.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
          matchDate.isBefore(endOfDay);
    });
  }

  @override
  Widget build(BuildContext context) {
    final availableDates = _getAvailableDates();
    final today = DateTime.now();
    final isToday = (DateTime date) =>
        date.year == today.year && date.month == today.month && date.day == today.day;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.85),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Month and Year Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('MMMM yyyy').format(selectedDate),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                  if (isToday(selectedDate))
                    Row(
                      children: [
                        Icon(
                          Icons.circle,
                          size: 8,
                          color: Colors.white.withOpacity(0.9),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'Today',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            // Dates List - Edge to Edge
            SizedBox(
              height: 75,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: availableDates.length,
                itemBuilder: (context, index) {
                  final date = availableDates[index];
                  final isSelected = selectedDate.year == date.year &&
                      selectedDate.month == date.month &&
                      selectedDate.day == date.day;
                  final hasMatches = _hasMatchesOnDate(date);
                  final dateIsToday = isToday(date);

                  return GestureDetector(
                    onTap: () => onDateSelected(date),
                    child: Container(
                      margin: EdgeInsets.only(
                        right: index < availableDates.length - 1 ? 14 : 0,
                      ),
                      width: 56,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Day name
                          Text(
                            DateFormat('EEE').format(date).toUpperCase(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                              color: isSelected
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 6),
                          // Day number with circle background if selected
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              if (isSelected)
                                Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                              Text(
                                date.day.toString(),
                                style: TextStyle(
                                  fontSize: isSelected ? 20 : 22,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? Theme.of(context).primaryColor
                                      : Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          // Indicator dots
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (dateIsToday)
                                Container(
                                  width: 4,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Theme.of(context).primaryColor
                                        : Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              if (hasMatches && !dateIsToday)
                                Container(
                                  width: 4,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Theme.of(context).primaryColor
                                        : Colors.white.withOpacity(0.8),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

