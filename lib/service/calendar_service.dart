import '../model/calendar_event.dart';
import '../model/course.dart';
import '../model/student.dart';

class CalendarService {
  final Student student;
  int _counter = 0;

  CalendarService(this.student) {
    _counter = student.events.length;
  }

  String nextId(String prefix) {
    _counter++;
    return '${prefix}_$_counter';
  }

  // Returns all events on [day] sorted by time (Classes, Exams, Assignments, Tasks).
  List<CalendarEvent> eventsForDay(DateTime day, {String typeFilter = 'All'}) {
    final List<CalendarEvent> result = [];
    for (final event in student.events) {
      if (!event.isSameDay(day)) continue;
      if (typeFilter != 'All' && event.typeLabel != typeFilter) continue;
      result.add(event);
    }
    result.sort((a, b) => a.date.compareTo(b.date));
    return result;
  }

  // Returns the 7 dates (Sunday to Saturday) of the week containing [anchor].
  List<DateTime> weekDays(DateTime anchor) {
    final normalized = DateTime(anchor.year, anchor.month, anchor.day);
    final sunday = normalized.subtract(Duration(days: normalized.weekday % 7));
    final List<DateTime> days = [];
    for (int i = 0; i < 7; i++) {
      days.add(DateTime(sunday.year, sunday.month, sunday.day + i));
    }
    return days;
  }

  int pendingCountForDay(DateTime day) {
    int count = 0;
    for (final event in eventsForDay(day)) {
      if (event.canComplete && !event.isDone) {
        count++;
      }
    }
    return count;
  }

  CalendarEvent addEvent(CalendarEvent event) {
    if (event.title.trim().isEmpty) {
      throw Exception('Title cannot be blank');
    }
    if (event.course != null && !_hasCourse(event.course!.id)) {
      throw Exception('Course not found');
    }
    event.title = event.title.trim();
    student.events.add(event);
    return event;
  }

  void toggleDone(String eventId) {
    final event = _findEvent(eventId);
    if (!event.canComplete) {
      throw Exception('${event.typeLabel} cannot be marked done');
    }
    event.toggleDone();
  }

  void deleteEvent(String eventId, bool confirmed) {
    if (!confirmed) {
      throw Exception('Deletion must be confirmed');
    }
    final event = _findEvent(eventId);
    student.events.remove(event);
  }

  bool _hasCourse(String courseId) {
    for (final Course c in student.courses) {
      if (c.id == courseId) return true;
    }
    return false;
  }

  CalendarEvent _findEvent(String eventId) {
    for (final event in student.events) {
      if (event.id == eventId) return event;
    }
    throw Exception('Event not found');
  }
}
