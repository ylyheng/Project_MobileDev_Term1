import '../model/calendar_event.dart';

class CalendarService {
  final List<CalendarEvent> events;
  int _counter;

  CalendarService([List<CalendarEvent>? events])
      : events = events ?? <CalendarEvent>[],
        _counter = events?.length ?? 0;

  List<CalendarEvent> eventsForDay(DateTime day,
      {String typeFilter = 'All'}) {
    final List<CalendarEvent> result = [];
    for (final event in events) {
      if (!event.isSameDay(day)) continue;
      if (typeFilter != 'All' && event.typeLabel != typeFilter) continue;
      result.add(event);
    }
    result.sort((a, b) => a.date.compareTo(b.date));
    return result;
  }

  List<DateTime> weekDays(DateTime anchor) {
    final normalized = DateTime(anchor.year, anchor.month, anchor.day);
    final sunday = normalized.subtract(Duration(days: normalized.weekday % 7));
    final List<DateTime> days = [];
    for (int i = 0; i < 7; i++) {
      days.add(DateTime(sunday.year, sunday.month, sunday.day + i));
    }
    return days;
  }

  CalendarEvent addEvent({
    required String title,
    required String type,
    required DateTime date,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) throw Exception('Title cannot be blank');
    if (!CalendarEvent.types.contains(type)) throw Exception('Unknown event type');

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
