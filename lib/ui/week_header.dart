import 'package:flutter/material.dart';

class WeekHeader extends StatelessWidget {
  final List<DateTime> week;
  final DateTime selectedDay;
  final ValueChanged<DateTime> onSelectDay;

  const WeekHeader({
    super.key,
    required this.week,
    required this.selectedDay,
    required this.onSelectDay,
  });

  static const List<String> _dayLetters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1E1F24),
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Row(
        children: [
          const SizedBox(width: 44),
          for (int i = 0; i < 7; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onSelectDay(week[i]),
                child: Column(
                  children: [
                    Text(
                      _dayLetters[i],
                      style: const TextStyle(fontSize: 11, color: Colors.white60),
                    ),
                    const SizedBox(height: 4),
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: week[i].day == selectedDay.day &&
                              week[i].month == selectedDay.month
                          ? const Color(0xFFA8C7FA)
                          : Colors.transparent,
                      child: Text(
                        '${week[i].day}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: week[i].day == selectedDay.day &&
                                  week[i].month == selectedDay.month
                              ? const Color(0xFF062E6F)
                              : Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
