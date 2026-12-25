import 'package:flutter_test/flutter_test.dart';

import 'package:velea/model/exam_event.dart';
import 'package:velea/model/task_event.dart';
import 'package:velea/service/calendar_service.dart';

void main() {
  final day = DateTime(2026, 12, 14);

  void expectTypeRejected(String type) {
    final service = CalendarService();

    expect(
      () => service.addEvent(title: 'Study', type: type, date: day),
      throwsException,
    );
    expect(service.events, isEmpty);
  }

  // Typical event creation, filtering, sorting, and month-grid behavior.
  group('Normal cases', () {
    test('starts with an empty event list', () {
      expect(CalendarService().events, isEmpty);
    });

    test('adds a task and trims its title', () {
      final service = CalendarService();

      final event = service.addEvent(
        title: '  Study  ',
        type: 'Task',
        date: day,
      );

      expect(event, isA<TaskEvent>());
      expect(event.title, 'Study');
      expect(service.events, hasLength(1));
    });

    test('adds an exam', () {
      final service = CalendarService();

      final event = service.addEvent(
        title: 'Final Exam',
        type: 'Exam',
        date: day,
      );

      expect(event, isA<ExamEvent>());
      expect(event.title, 'Final Exam');
      expect(service.events, hasLength(1));
    });

    test('gives added events different IDs', () {
      final service = CalendarService();
      final task = service.addEvent(title: 'Study', type: 'Task', date: day);
      final exam = service.addEvent(title: 'Final', type: 'Exam', date: day);

      expect(task.id, isNot(exam.id));
    });

    test('returns daily events in time order', () {
      final service = CalendarService([
        ExamEvent(
          id: '2',
          title: 'Later',
          date: DateTime(2026, 12, 14, 16),
        ),
        TaskEvent(
          id: '1',
          title: 'Earlier',
          date: DateTime(2026, 12, 14, 8),
        ),
      ]);

      final events = service.eventsForDay(day);

      expect(events.map((event) => event.title), ['Earlier', 'Later']);
    });

    test('filters events to tasks', () {
      final service = CalendarService([
        TaskEvent(id: '1', title: 'Study', date: day),
        ExamEvent(id: '2', title: 'Final', date: day),
      ]);

      final events = service.eventsForDay(day, typeFilter: 'Task');

      expect(events, hasLength(1));
      expect(events.single, isA<TaskEvent>());
    });

    test('filters events to exams', () {
      final service = CalendarService([
        TaskEvent(id: '1', title: 'Study', date: day),
        ExamEvent(id: '2', title: 'Final', date: day),
      ]);

      final events = service.eventsForDay(day, typeFilter: 'Exam');

      expect(events, hasLength(1));
      expect(events.single, isA<ExamEvent>());
    });

    test('returns tasks and exams when the filter is All', () {
      final service = CalendarService([
        TaskEvent(id: '1', title: 'Study', date: day),
        ExamEvent(id: '2', title: 'Final', date: day),
      ]);

      expect(service.eventsForDay(day), hasLength(2));
    });

    test('finds an event when its time differs from the requested day', () {
      final service = CalendarService([
        TaskEvent(
          id: '1',
          title: 'Study',
          date: DateTime(2026, 12, 14, 18),
        ),
      ]);

      expect(service.eventsForDay(day), hasLength(1));
    });

    test('toggles an event done and not done through the service', () {
      final event = TaskEvent(id: '1', title: 'Study', date: day);
      final service = CalendarService([event]);

      service.toggleDone(event.id);
      expect(event.isDone, isTrue);

      service.toggleDone(event.id);
      expect(event.isDone, isFalse);
    });

    test('returns the five-week date range for December 2026', () {
      final days = CalendarService().monthDays(day);

      expect(days, hasLength(35));
      expect(days.first, DateTime(2026, 11, 29));
      expect(days.last, DateTime(2027, 1, 2));
    });
  });

  // Check calendar boundaries and dates with no matching events.
  group('Edge cases', () {
    test('returns no events when a day has none', () {
      final service = CalendarService([
        TaskEvent(id: '1', title: 'Study', date: day),
      ]);

      expect(service.eventsForDay(DateTime(2026, 12, 15)), isEmpty);
    });

    test('uses six rows for a month that needs them', () {
      final days = CalendarService().monthDays(DateTime(2026, 8, 1));

      expect(days, hasLength(42));
      expect(days.first, DateTime(2026, 7, 26));
      expect(days.last, DateTime(2026, 9, 5));
    });

    test('does not include events from the previous or next day', () {
      final service = CalendarService([
        TaskEvent(
          id: '1',
          title: 'Previous day',
          date: DateTime(2026, 12, 13, 23),
        ),
        TaskEvent(id: '2', title: 'Today', date: day),
        TaskEvent(
          id: '3',
          title: 'Next day',
          date: DateTime(2026, 12, 15),
        ),
      ]);

      final events = service.eventsForDay(day);

      expect(events, hasLength(1));
      expect(events.single.title, 'Today');
    });
  });

  // Invalid input and unknown event IDs must be rejected.
  group('Invalid cases', () {
    test('rejects an empty title', () {
      final service = CalendarService();

      expect(
        () => service.addEvent(title: '', type: 'Task', date: day),
        throwsException,
      );
      expect(service.events, isEmpty);
    });

    test('rejects a title containing only spaces', () {
      final service = CalendarService();

      expect(
        () => service.addEvent(title: '   ', type: 'Task', date: day),
        throwsException,
      );
      expect(service.events, isEmpty);
    });

    test('rejects an unknown event type', () {
      expectTypeRejected('Unknown');
    });

    test('rejects the Event type', () {
      expectTypeRejected('Event');
    });

    test('rejects the Class type', () {
      expectTypeRejected('Class');
    });

    test('rejects the Assignment type', () {
      expectTypeRejected('Assignment');
    });

    test('cannot complete an event that does not exist', () {
      final service = CalendarService();

      expect(() => service.toggleDone('missing'), throwsException);
    });
  });
}
