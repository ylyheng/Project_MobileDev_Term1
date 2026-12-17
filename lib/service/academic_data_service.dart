import '../model/assignment.dart';
import '../model/course.dart';
import '../model/exam.dart';
import '../model/priority.dart';
import '../model/student.dart';
import '../model/task.dart';

class AcademicDataService {
  Student createSampleStudent({
    String studentName = 'Lyheng',
    DateTime? referenceDate,
  }) {
    final now = referenceDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final sunday = today.subtract(Duration(days: today.weekday % 7));

    final mobileDev = Course(
      'c1',
      'Mobile Development',
      'Monday',
      '08:00',
      '10:00',
      room: 'Lab 2',
    );
    final dbSystems = Course(
      'c2',
      'Database Systems',
      'Tuesday',
      '10:00',
      '12:00',
    );
    final softwareEng = Course(
      'c3',
      'Software Engineering',
      'Thursday',
      '13:00',
      '15:00',
      room: 'Room 4',
    );

    final student = Student(studentName);
    student.courses.addAll([mobileDev, dbSystems, softwareEng]);

    // Add weekly classes as ClassSession CalendarEvents
    for (final course in student.courses) {
      final classDay = sunday.add(Duration(days: course.weekday % 7));
      student.events.add(course.toSession(classDay, id: 'cls_${course.id}'));
    }

    // Add exams as Exam CalendarEvents
    student.events.addAll([
      Exam(
        id: 'ex_1',
        title: 'Mobile Exam',
        date: DateTime(today.year, today.month, today.day + 2, 9, 0),
        course: mobileDev,
        room: 'Hall A',
      ),
      Exam(
        id: 'ex_2',
        title: 'DB Exam',
        date: DateTime(today.year, today.month, today.day + 1, 10, 0),
        course: dbSystems,
        room: 'Lab 1',
      ),
    ]);

    // Add assignments as Assignment CalendarEvents
    student.events.addAll([
      Assignment(
        id: 'asg_1',
        title: 'Study Planner Project',
        dueDate: DateTime(today.year, today.month, today.day, 19, 0),
        course: mobileDev,
        priority: Priority.high,
      ),
      Assignment(
        id: 'asg_2',
        title: 'DB Design Report',
        dueDate: DateTime(today.year, today.month, today.day + 1, 17, 0),
        course: dbSystems,
        priority: Priority.medium,
      ),
    ]);

    // Add personal study tasks as Task CalendarEvents
    student.events.addAll([
      Task(
        'tsk_1',
        'Review CalendarEvent notes',
        date: DateTime(today.year, today.month, today.day, 16, 0),
        priority: Priority.high,
        course: mobileDev,
      ),
      Task(
        'tsk_2',
        'Practice SQL queries',
        date: DateTime(today.year, today.month, today.day + 1, 14, 0),
        priority: Priority.medium,
        course: dbSystems,
      ),
    ]);

    return student;
  }
}
