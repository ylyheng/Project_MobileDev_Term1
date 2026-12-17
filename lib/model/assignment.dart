import 'calendar_event.dart';
import 'priority.dart';

class Assignment extends CalendarEvent {
  Priority priority;
  bool isCompleted;

  Assignment({
    required super.id,
    required super.title,
    required DateTime dueDate,
    super.course,
    this.priority = Priority.high,
    this.isCompleted = false,
  }) : super(date: dueDate);

  @override
  String get typeLabel => 'Assignment';

  @override
  bool get canComplete => true;

  @override
  bool get isDone => isCompleted;

  @override
  void toggleDone() {
    isCompleted = !isCompleted;
  }

  @override
  String get subtitle => 'Due $timeText • ${priority.name} priority';
}
