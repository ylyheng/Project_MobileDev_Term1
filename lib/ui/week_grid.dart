import 'package:flutter/material.dart';
import '../model/calendar_event.dart';
import '../service/calendar_service.dart';

class WeekGrid extends StatefulWidget {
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

  @override
  State<WeekGrid> createState() => _WeekGridState();
}

class _WeekGridState extends State<WeekGrid> {
  static const double _rowHeight = 56;
  static const int _startHour = 1;
  static const int _endHour = 23;

  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(initialScrollOffset: 6 * _rowHeight);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'Class':
        return const Color(0xFF5B7C99);
      case 'Exam':
        return const Color(0xFFD96C6C);
      case 'Assignment':
        return const Color(0xFF4C9A8A);
      default:
        return const Color(0xFF7A7FC7);
    }
  }

  Color _typeTint(String type) {
    switch (type) {
      case 'Class':
        return const Color(0xFFEEF3F7);
      case 'Exam':
        return const Color(0xFFFBEAEA);
      case 'Assignment':
        return const Color(0xFFEAF6F3);
      default:
        return const Color(0xFFF0F1FA);
    }
  }

  String _hourLabel(int hour) {
    if (hour == 12) return '12 PM';
    if (hour < 12) return '$hour AM';
    return '${hour - 12} PM';
  }

  List<CalendarEvent> _eventsAtHour(DateTime day, int hour) {
    final dayEvents = widget.service.eventsForDay(day, typeFilter: widget.typeFilter);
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
    final hourCount = _endHour - _startHour + 1;
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.only(bottom: 72, top: 2),
      itemCount: hourCount,
      itemBuilder: (context, index) {
        final hour = _startHour + index;
        return SizedBox(
          height: _rowHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 52,
                child: Padding(
                  padding: const EdgeInsets.only(top: 6, right: 8),
                  child: Text(
                    _hourLabel(hour),
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF8A94A1),
                    ),
                  ),
                ),
              ),
              for (final day in widget.week)
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Color(0xFFEDF0F3)),
                        left: BorderSide(color: Color(0xFFF1F3F5)),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final event in _eventsAtHour(day, hour))
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 2),
                              child: Material(
                                color: _typeTint(event.typeLabel),
                                borderRadius: BorderRadius.circular(6),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(6),
                                  onTap: () => widget.onTapEvent(event),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border(
                                        left: BorderSide(
                                          color: _typeColor(event.typeLabel),
                                          width: 3,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      event.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 10,
                                        height: 1.2,
                                        fontWeight: FontWeight.w600,
                                        color: event.isDone
                                            ? const Color(0xFF8A94A1)
                                            : const Color(0xFF2E3A46),
                                        decoration: event.isDone
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),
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
        );
      },
    );
  }
}
