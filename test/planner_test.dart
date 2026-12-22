import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:velea/main.dart';
import 'package:velea/model/assignment_event.dart';
import 'package:velea/model/calendar_event.dart';
import 'package:velea/model/class_event.dart';
import 'package:velea/model/exam_event.dart';
import 'package:velea/model/general_event.dart';
import 'package:velea/service/calendar_service.dart';

void main() {
  final monday = DateTime(2026, 12, 14);

  test('starts with an empty event list', () {
    expect(CalendarService().events, isEmpty);
  });

  test('factory creates the matching subclass for each type', () {
    final event = CalendarEvent.create(
      id: 'e1',
      title: 'Study',
      type: 'Exam',
      date: monday,
    );

    expect(event, isA<ExamEvent>());
    expect(event.typeLabel, 'Exam');
    expect(event.subtitle, 'Exam');

    expect(
      CalendarEvent.create(
        id: 'e2',
        title: 'Lecture',
        type: 'Class',
        date: monday,
      ),
      isA<ClassEvent>(),
    );
    expect(
      CalendarEvent.create(
        id: 'e3',
        title: 'Report',
        type: 'Assignment',
        date: monday,
      ),
      isA<AssignmentEvent>(),
    );
    expect(
      CalendarEvent.create(
        id: 'e4',
        title: 'Personal',
        type: 'Event',
        date: monday,
      ),
      isA<GeneralEvent>(),
    );
  });

  test('eventsForDay filters by day and type, sorted by time', () {
    final service = CalendarService([
      ExamEvent(
          id: 'e2', title: 'Later', date: DateTime(2026, 12, 14, 16)),
      ExamEvent(
          id: 'e3', title: 'Other day', date: DateTime(2026, 12, 15, 9)),
      ClassEvent(
          id: 'e1', title: 'Earlier', date: DateTime(2026, 12, 14, 8)),
    ]);

    expect(service.eventsForDay(monday).map((e) => e.title).toList(),
        ['Earlier', 'Later']);
    expect(service.eventsForDay(monday, typeFilter: 'Exam').length, 1);
  });

  test('weekDays returns Sunday through Saturday', () {
    final week = CalendarService().weekDays(monday);

    expect(week.length, 7);
    expect(week.first, DateTime(2026, 12, 13));
    expect(week.last, DateTime(2026, 12, 19));
  });

  test('addEvent validates input and creates the right subclass', () {
    final service = CalendarService([
      GeneralEvent(id: 'ev_1', title: 'Existing', date: monday),
    ]);

    expect(
      () => service.addEvent(title: '  ', type: 'Event', date: monday),
      throwsException,
    );
    expect(
      () => service.addEvent(title: 'New', type: 'Unknown', date: monday),
      throwsException,
    );

    final added = service.addEvent(
      title: '  New Task  ',
      type: 'Assignment',
      date: monday,
    );
    expect(added, isA<AssignmentEvent>());
    expect(added.id, 'ev_2');
    expect(added.title, 'New Task');
    expect(service.events.length, 2);
  });

  test('toggleDone flips completion polymorphically for matching id', () {
    final event = GeneralEvent(id: 'e1', title: 'Review', date: monday);
    final service = CalendarService([event]);

    service.toggleDone('e1');
    expect(event.isDone, true);
    service.toggleDone('e1');
    expect(event.isDone, false);
    expect(() => service.toggleDone('missing'), throwsException);
  });

  testWidgets('shows week grid and toggles completion on tap', (tester) async {
    final service = CalendarService([
      GeneralEvent(
        id: 'e1',
        title: 'Review Notes',
        date: DateTime(2026, 12, 14, 7),
      ),
    ]);

    await tester.pumpWidget(VeleaApp(service: service, initialDate: monday));
    await tester.pumpAndSettle();

    expect(find.text('December'), findsOneWidget);
    expect(find.text('Review Notes'), findsOneWidget);

    await tester.tap(find.text('Review Notes'));
    await tester.pumpAndSettle();

    expect(service.events.single.isDone, true);
    final text = tester.widget<Text>(find.text('Review Notes'));
    expect(text.style?.decoration, TextDecoration.lineThrough);
  });

  testWidgets('filters events via drawer', (tester) async {
    final service = CalendarService([
      GeneralEvent(
        id: 'e1',
        title: 'Review Notes',
        date: DateTime(2026, 12, 14, 7),
      ),
      ExamEvent(
        id: 'e2',
        title: 'Database Midterm',
        date: DateTime(2026, 12, 14, 7, 30),
      ),
    ]);

    await tester.pumpWidget(VeleaApp(service: service, initialDate: monday));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Exams'));
    await tester.pumpAndSettle();

    expect(find.text('Database Midterm'), findsOneWidget);
    expect(find.text('Review Notes'), findsNothing);
  });

  testWidgets('validates and saves a new event via dialog', (tester) async {
    final service = CalendarService();

    await tester.pumpWidget(VeleaApp(service: service, initialDate: monday));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add event'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a title'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'New Study Task');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(service.events.single, isA<GeneralEvent>());
    expect(service.events.single.title, 'New Study Task');
    expect(service.events.single.date.hour, 14);
    expect(find.text('New Study Task'), findsOneWidget);
  });

  testWidgets('navigates between weeks', (tester) async {
    await tester.pumpWidget(VeleaApp(initialDate: monday));
    await tester.pumpAndSettle();

    expect(find.text('December'), findsOneWidget);
    await tester.tap(find.byTooltip('Next week'));
    await tester.pumpAndSettle();
    expect(find.text('December'), findsOneWidget);
  });
}
