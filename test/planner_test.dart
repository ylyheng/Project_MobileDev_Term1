import 'package:flutter_test/flutter_test.dart';
import 'package:velea/model/calendar_event.dart';
import 'package:velea/model/exam_event.dart';
import 'package:velea/model/task_event.dart';
import 'package:velea/service/calendar_service.dart';

void main() {
  final monday = DateTime(2026, 12, 14);

  group('Normal cases', () {
    test('starts with an empty event list', () {
      expect(CalendarService().events, isEmpty);
    });

    test('creates a task and an exam', () {
      expect(
        CalendarEvent.create(
          id: '1',
          title: 'Exam',
          type: 'Exam',
          date: monday,
        ),
        isA<ExamEvent>(),
      );
      expect(
        CalendarEvent.create(
          id: '2',
          title: 'Personal',
          type: 'Task',
          date: monday,
        ),
        isA<TaskEvent>(),
      );
    });

    test('gets events for a day in time order', () {
      final service = CalendarService([
        ExamEvent(id: '2', title: 'Later', date: DateTime(2026, 12, 14, 16)),
        TaskEvent(
          id: '1',
          title: 'Earlier',
          date: DateTime(2026, 12, 14, 8),
        ),
      ]);

      final events = service.eventsForDay(monday);

      expect(events.first.title, 'Earlier');
      expect(events.last.title, 'Later');
    });

    test('gets events matching a type filter', () {
      final service = CalendarService([
        TaskEvent(id: '1', title: 'Study', date: monday),
        ExamEvent(id: '2', title: 'Exam', date: monday),
      ]);

      final events = service.eventsForDay(monday, typeFilter: 'Exam');

      expect(events.length, 1);
      expect(events.first.title, 'Exam');
    });

    test('gets all dates shown in the December month grid', () {
      final days = CalendarService().monthDays(monday);

      expect(days.length, 35);
      expect(days.first, DateTime(2026, 11, 29));
      expect(days.last, DateTime(2027, 1, 2));
    });

    test('adds a task and trims its title', () {
      final service = CalendarService();

      final event = service.addEvent(
        title: '  New Task  ',
        type: 'Task',
        date: monday,
      );

      expect(event, isA<TaskEvent>());
      expect(event.title, 'New Task');
      expect(service.events.length, 1);
    });

    test('toggles an event as done and undone', () {
      final event = TaskEvent(id: '1', title: 'Review', date: monday);
      final service = CalendarService([event]);

      service.toggleDone('1');
      expect(event.isDone, true);

      service.toggleDone('1');
      expect(event.isDone, false);
    });
  });

  group('Edge cases', () {
    test('returns no events for a day without events', () {
      final service = CalendarService([
        TaskEvent(id: '1', title: 'Study', date: monday),
      ]);

      expect(service.eventsForDay(DateTime(2026, 12, 15)), isEmpty);
    });

    test('uses six rows for a month that needs them', () {
      final days = CalendarService().monthDays(DateTime(2026, 8, 1));

      expect(days.length, 42);
      expect(days.first, DateTime(2026, 7, 26));
      expect(days.last, DateTime(2026, 9, 5));
    });
  });

  group('Invalid cases', () {
    test('does not add an event with a blank title', () {
      final service = CalendarService();

      expect(
        () => service.addEvent(title: '  ', type: 'Task', date: monday),
        throwsException,
      );
      expect(service.events, isEmpty);
    });

    test('does not add an event with an unknown type', () {
      final service = CalendarService();

      expect(
        () => service.addEvent(title: 'Study', type: 'Unknown', date: monday),
        throwsException,
      );
      expect(service.events, isEmpty);
    });

    test('does not add old event, class, or assignment types', () {
      final service = CalendarService();

      expect(
        () => service.addEvent(title: 'Study', type: 'Event', date: monday),
        throwsException,
      );
      expect(
        () => service.addEvent(
          title: 'Lecture',
          type: 'Class',
          date: monday,
        ),
        throwsException,
      );
      expect(
        () => service.addEvent(
          title: 'Report',
          type: 'Assignment',
          date: monday,
        ),
        throwsException,
      );
      expect(service.events, isEmpty);
    });

    test('cannot complete an event that does not exist', () {
      final service = CalendarService();

      expect(() => service.toggleDone('missing'), throwsException);
    });
  });
}
