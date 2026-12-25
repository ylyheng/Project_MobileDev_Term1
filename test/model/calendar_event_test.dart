import 'package:flutter_test/flutter_test.dart';
import 'package:velea/model/calendar_event.dart';
import 'package:velea/model/exam_event.dart';
import 'package:velea/model/task_event.dart';

void main() {
  final day = DateTime(2026, 12, 14);

  group('Normal cases', () {
    test('creates a task', () {
      final event = CalendarEvent.create(
        id: '1',
        title: 'Study',
        type: 'Task',
        date: day,
      );

      expect(event, isA<TaskEvent>());
    });

    test('creates an exam', () {
      final event = CalendarEvent.create(
        id: '2',
        title: 'Final',
        type: 'Exam',
        date: day,
      );

      expect(event, isA<ExamEvent>());
    });

    test('matches the same date even when the time is different', () {
      final event = TaskEvent(
        id: '1',
        title: 'Study',
        date: DateTime(2026, 12, 14, 8),
      );

      expect(event.isSameDay(DateTime(2026, 12, 14, 20)), isTrue);
    });

    test('can mark an event done and then not done', () {
      final event = TaskEvent(id: '1', title: 'Study', date: day);

      event.toggleDone();
      expect(event.isDone, isTrue);

      event.toggleDone();
      expect(event.isDone, isFalse);
    });
  });
}
