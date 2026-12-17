import 'calendar_event.dart';
import 'priority.dart';

class Task extends CalendarEvent {
  Priority priority;
  bool isCompleted;

  Task(
    String id,
    String title, {
    DateTime? date,
    this.priority = Priority.medium,
    super.course,
    this.isCompleted = false,
  }) : super(
          id: id,
          title: title,
          date: date ?? DateTime.now(),
        );

  @override
  String get typeLabel => 'Task';

  @override
  bool get canComplete => true;

  @override
  bool get isDone => isCompleted;

  @override
  void toggleDone() {
    isCompleted = !isCompleted;
  }

  @override
  String get subtitle => '$timeText • ${priority.name} priority';
}
