import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:velea/main.dart';
import 'package:velea/model/assignment.dart';
import 'package:velea/model/course.dart';
import 'package:velea/model/exam.dart';
import 'package:velea/model/student.dart';
import 'package:velea/model/task.dart';

void main() {
  Student buildStudent(DateTime day) {
    final course = Course(
      'c1',
      'Mobile Development',
      'Monday',
      '08:00',
      '10:00',
      room: 'Lab 2',
    );
    final student = Student('Lyheng')..courses.add(course);
    student.events.addAll([
      course.toSession(day, id: 'cls_1'),
      Exam(
        id: 'ex_1',
        title: 'Mobile Midterm',
        date: DateTime(day.year, day.month, day.day, 11, 0),
        course: course,
      ),
      Assignment(
        id: 'asg_1',
        title: 'Study Planner Project',
        dueDate: DateTime(day.year, day.month, day.day, 13, 0),
        course: course,
      ),
      Task(
        'tsk_1',
        'Review CalendarEvent',
        date: DateTime(day.year, day.month, day.day, 14, 0),
        course: course,
      ),
    ]);
    return student;
  }

  testWidgets('shows merged calendar events on week grid and filters via drawer',
      (tester) async {
    final monday = DateTime(2026, 12, 14);
    await tester.pumpWidget(
      VeleaApp(
        initialStudent: buildStudent(monday),
        initialDate: monday,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('December'), findsOneWidget);
    expect(find.text('Mobile Development'), findsOneWidget);
    expect(find.text('Mobile Midterm'), findsOneWidget);
    expect(find.text('Study Planner Project'), findsOneWidget);
    expect(find.text('Review CalendarEvent'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tasks'));
    await tester.pumpAndSettle();

    expect(find.text('Review CalendarEvent'), findsOneWidget);
    expect(find.text('Mobile Midterm'), findsNothing);
  });

  testWidgets('validates form and navigates via GoRouter after adding an event',
      (tester) async {
    final monday = DateTime(2026, 12, 14);
    await tester.pumpWidget(
      VeleaApp(
        initialStudent: buildStudent(monday),
        initialDate: monday,
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to /add via GoRouter
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Submit empty form -> shows validation error and stays on AddEventPage
    await tester.tap(find.text('Save Event'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a title'), findsOneWidget);

    // Enter valid title and save -> context.pop back and show new event
    await tester.enterText(find.byType(TextFormField).first, 'New Study Task');
    await tester.tap(find.text('Save Event'));
    await tester.pumpAndSettle();

    expect(find.text('New Study Task'), findsOneWidget);

    // Tap the event to open showModalBottomSheet() and mark it done
    await tester.tap(find.text('New Study Task'));
    await tester.pumpAndSettle();
    expect(find.text('Mark Done'), findsOneWidget);
    await tester.tap(find.text('Mark Done'));
    await tester.pumpAndSettle();
  });
}
