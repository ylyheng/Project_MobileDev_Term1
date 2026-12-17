import 'calendar_event.dart';
import 'course.dart';

class ClassSession extends CalendarEvent {
  String endTimeText;
  String? room;

  ClassSession({
    required super.id,
    required super.title,
    required super.date,
    required this.endTimeText,
    required Course super.course,
    this.room,
  });

  @override
  String get typeLabel => 'Class';

  @override
  String get subtitle {
    final place = room ?? course?.room;
    if (place != null && place.isNotEmpty) {
      return '$timeText - $endTimeText • $place';
    }
    return '$timeText - $endTimeText';
  }
}
