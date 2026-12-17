import 'course.dart';

// Abstract base class unifying every item on the student's calendar.
abstract class CalendarEvent {
  String id;
  String title;
  DateTime date;
  Course? course;

  CalendarEvent({
    required this.id,
    required this.title,
    required this.date,
    this.course,
  });

  String get typeLabel;
  String get subtitle;

  bool get canComplete => false;
  bool get isDone => false;

  void toggleDone() {}

  bool isSameDay(DateTime other) {
    return date.year == other.year &&
        date.month == other.month &&
        date.day == other.day;
  }

  String get timeText {
    final h = date.hour.toString().padLeft(2, '0');
    final m = date.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
