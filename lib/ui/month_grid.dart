import 'package:flutter/material.dart';
import '../model/calendar_event.dart';
import '../service/calendar_service.dart';

class MonthGrid extends StatelessWidget {
  final DateTime selectedDay;
  final String typeFilter;
  final CalendarService service;
  final ValueChanged<DateTime> onSelectDay;
  final ValueChanged<CalendarEvent> onTapEvent;

  const MonthGrid({
    super.key,
    required this.selectedDay,
    required this.typeFilter,
    required this.service,
    required this.onSelectDay,
    required this.onTapEvent,
  });

  static const _weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  Widget _buildDayCell(BuildContext context, DateTime day) {
    final events = service.eventsForDay(day, typeFilter: typeFilter);
    final isCurrentMonth = day.month == selectedDay.month;
    final isSelected = _isSameDay(day, selectedDay);
    final isToday = _isSameDay(day, DateTime.now());
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        color: isSelected ? primary.withValues(alpha: 0.08) : Colors.white,
        border: Border.all(color: const Color(0xFFE6E8EC)),
      ),
      child: InkWell(
        onTap: () => onSelectDay(day),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${day.day}',
                style: TextStyle(
                  color: isCurrentMonth
                      ? const Color(0xFF1F2933)
                      : const Color(0xFF9AA2AC),
                  fontWeight: isSelected || isToday
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
              for (final event in events.take(2))
                GestureDetector(
                  onTap: () => onTapEvent(event),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 2),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 2,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: event.color.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      event.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 9,
                        color: event.color,
                        decoration:
                            event.isDone ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                ),
              if (events.length > 2)
                Text(
                  '+${events.length - 2} more',
                  style: const TextStyle(fontSize: 9, color: Color(0xFF6B7280)),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = service.monthDays(selectedDay);
    final weekCount = days.length ~/ 7;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cellHeight = (constraints.maxHeight - 32) / weekCount;

        return Column(
          children: [
            SizedBox(
              height: 32,
              child: Row(
                children: [
                  for (final weekday in _weekdays)
                    Expanded(
                      child: Center(
                        child: Text(
                          weekday,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisExtent: cellHeight,
                ),
                itemCount: days.length,
                itemBuilder: (context, index) {
                  return _buildDayCell(context, days[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
