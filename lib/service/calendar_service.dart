import '../model/calendar_event.dart';

class CalendarService {
  final List<CalendarEvent> events;
  int _counter;

  CalendarService([List<CalendarEvent>? events])
      : events = events ?? <CalendarEvent>[],
        _counter = events?.length ?? 0;

  List<CalendarEvent> eventsForDay(DateTime day, {String typeFilter = 'All'}) {
    final List<CalendarEvent> result = [];
    for (final event in events) {
      if (!event.isSameDay(day)) continue;
      if (typeFilter != 'All' && event.typeLabel != typeFilter) continue;
      result.add(event);
    }
    result.sort((a, b) => a.date.compareTo(b.date));
    return result;
  }

  List<DateTime> monthDays(DateTime month) {
    final firstDay = DateTime(month.year, month.month);
    final firstSunday = firstDay.subtract(Duration(days: firstDay.weekday % 7));
    final lastDay = DateTime(month.year, month.month + 1, 0);
    final lastSaturday = lastDay.add(Duration(days: 6 - lastDay.weekday % 7));
    final dayCount = lastSaturday.difference(firstSunday).inDays + 1;

    return List.generate(
      dayCount,
      (index) => firstSunday.add(Duration(days: index)),
    );
  }

  CalendarEvent addEvent({
    required String title,
    required String type,
    required DateTime date,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) throw Exception('Title cannot be blank');
    if (!CalendarEvent.types.contains(type))
      throw Exception('Unknown event type');

    _counter++;
    final event = CalendarEvent.create(
      id: 'ev_$_counter',
      title: trimmed,
      type: type,
      date: date,
    );
    events.add(event);
    return event;
  }

  void toggleDone(String eventId) {
    for (final event in events) {
      if (event.id == eventId) {
        event.toggleDone();
        return;
      }
    }
    throw Exception('Event not found');
  }
}
