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

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = DateTime.now();

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF6F7F9),
        border: Border(
          bottom: BorderSide(color: Color(0xFFE6E8EC)),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(0, 10, 8, 10),
      child: Row(
        children: [
          const SizedBox(width: 52),
          for (int i = 0; i < 7; i++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onSelectDay(week[i]),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _dayLetters[i],
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7B8794),
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _isSameDay(week[i], selectedDay)
                            ? theme.colorScheme.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: _isSameDay(week[i], today) &&
                                !_isSameDay(week[i], selectedDay)
                            ? Border.all(color: theme.colorScheme.primary, width: 1.2)
                            : null,
                      ),
                      child: Text(
                        '${week[i].day}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: _isSameDay(week[i], selectedDay)
                              ? Colors.white
                              : const Color(0xFF2C3A47),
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
