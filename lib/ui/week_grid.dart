import 'package:flutter/material.dart';
import '../model/calendar_event.dart';
import '../service/calendar_service.dart';

class WeekGrid extends StatelessWidget {
  final List<DateTime> week;
  final CalendarService service;
  final String typeFilter;
  final ValueChanged<CalendarEvent> onTapEvent;

  const WeekGrid({
    super.key,
    required this.week,
    required this.service,
    required this.typeFilter,
    required this.onTapEvent,
  });

  Color _typeColor(String type) {
    if (type == 'Class') return Colors.indigo;
    if (type == 'Exam') return Colors.red;
    if (type == 'Assignment') return Colors.teal;
    return Colors.deepPurple;
  }

  String _hourLabel(int hour) {
    if (hour < 12) return '$hour\nam';
    if (hour == 12) return '12\npm';
    return '${hour - 12}\npm';
  }

  List<CalendarEvent> _eventsAtHour(DateTime day, int hour) {
    final dayEvents = service.eventsForDay(day, typeFilter: typeFilter);
    final List<CalendarEvent> matches = [];
    for (final event in dayEvents) {
      if (event.date.hour == hour) {
        matches.add(event);
      }
    }
    return matches;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (int hour = 7; hour <= 22; hour++)
          Row(
            children: [
              SizedBox(
                width: 44,
                height: 60,
                child: Text(
                  _hourLabel(hour),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 10, color: Colors.white54),
                ),
              ),
              for (final day in week)
                Expanded(
                  child: Container(
                    height: 60,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white12, width: 0.5),
                    ),
                    child: Column(
                      children: [
                        for (final event in _eventsAtHour(day, hour))
                          Expanded(
                            child: GestureDetector(
                              onTap: () => onTapEvent(event),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(2),
                                margin: const EdgeInsets.only(bottom: 2),
                                color: _typeColor(event.typeLabel),
                                child: Text(
                                  event.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Colors.white,
                                    decoration: event.isDone
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
