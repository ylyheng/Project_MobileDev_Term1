import 'package:flutter_test/flutter_test.dart';
import 'package:velea/model/assignment.dart';
import 'package:velea/model/course.dart';
import 'package:velea/model/exam.dart';
import 'package:velea/model/student.dart';
import 'package:velea/model/task.dart';
import 'package:velea/service/academic_data_service.dart';
import 'package:velea/service/calendar_service.dart';

void main() {
  late Student student;
  late CalendarService service;
  late Course mobileDev;
  final monday = DateTime(2026, 12, 14);

  setUp(() {
    student = Student('Lyheng');
    mobileDev = Course(
      'c1',
      'Mobile Development',
      'Monday',
      '08:00',
      '10:00',
      room: 'Lab 2',
    );
    student.courses.add(mobileDev);
    service = CalendarService(student);
  });

  test('merges class, exam, assignment, and task sorted by time', () {
    service.addEvent(
      Assignment(
        id: 'a1',
        title: 'Report',
        dueDate: DateTime(2026, 12, 14, 23, 59),
        course: mobileDev,
      ),
    );
    service.addEvent(
      Task(
        't1',
        'Review notes',
        date: DateTime(2026, 12, 14, 16, 0),
        course: mobileDev,
      ),
    );
    service.addEvent(mobileDev.toSession(monday, id: 'cls_1'));
    service.addEvent(
      Exam(
        id: 'e1',
        title: 'Midterm',
        date: DateTime(2026, 12, 14, 13, 0),
        course: mobileDev,
      ),
    );

    final events = service.eventsForDay(monday);
    expect(events.map((e) => e.typeLabel).toList(), [
      'Class',
      'Exam',
      'Task',
      'Assignment',
    ]);
    expect(service.eventsForDay(monday, typeFilter: 'Exam').length, 1);
  });

  test('rejects blank title and unknown course', () {
    final otherCourse = Course('x', 'Other', 'Friday', '08:00', '09:00');
    expect(
      () => service.addEvent(Task('t1', '   ', date: monday)),
      throwsException,
    );
    expect(
      () => service.addEvent(Task('t2', 'Valid', course: otherCourse, date: monday)),
      throwsException,
    );
  });

  test('toggles completion only on completable events', () {
    final session = mobileDev.toSession(monday, id: 'cls_1');
    final task = Task('t1', 'Read chapter', date: monday);
    service.addEvent(session);
    service.addEvent(task);

    service.toggleDone(task.id);
    expect(task.isDone, true);
    expect(() => service.toggleDone(session.id), throwsException);
  });

  test('requires confirmation before deleting an event', () {
    final task = Task('t1', 'Keep me', date: monday);
    service.addEvent(task);

    expect(() => service.deleteEvent(task.id, false), throwsException);
    expect(student.events.length, 1);

    service.deleteEvent(task.id, true);
    expect(student.events.isEmpty, true);
  });

  test('sample data populates merged student events', () {
    final sample = AcademicDataService().createSampleStudent(referenceDate: monday);
    final sampleService = CalendarService(sample);
    expect(sampleService.eventsForDay(monday).isNotEmpty, true);
  });
}
