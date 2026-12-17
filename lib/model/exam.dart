import 'calendar_event.dart';

class Exam extends CalendarEvent {
  String? room;

  Exam({
    required super.id,
    required super.title,
    required super.date,
    super.course,
    this.room,
  });

  @override
  String get typeLabel => 'Exam';

  @override
  String get subtitle {
    final place = room ?? course?.room;
    if (place != null && place.isNotEmpty) {
      return '$timeText • $place';
    }
    return timeText;
  }
}
