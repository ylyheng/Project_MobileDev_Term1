import '../model/assignment.dart';
import '../model/course.dart';
import '../model/exam.dart';

class AcademicDataService {
  final List<Course> _timetable = [
    Course('c1', 'Mobile Development', 'Monday', '08:00', '10:00',
        room: 'Lab 2'),
    Course('c2', 'Database Systems', 'Tuesday', '10:00', '12:00'),
    Course('c3', 'Software Engineering', 'Thursday', '13:00', '15:00',
        room: 'Room 4'),
  ];

  final List<Exam> _exams = [
    Exam('Mobile Development Exam', DateTime(2026, 12, 16)),
    Exam('Database Systems Exam', DateTime(2026, 12, 23)),
  ];

  final List<Assignment> _assignments = [
    Assignment('Study planner project', 'Mobile Development',
        DateTime(2026, 12, 9)),
    Assignment(
        'Database design', 'Database Systems', DateTime(2026, 12, 12)),
  ];

  List<Course> getTimetable() {
    return List<Course>.unmodifiable(_timetable);
  }

  List<Exam> getExams() {
    return List<Exam>.unmodifiable(_exams);
  }

  List<Assignment> getAssignments() {
    return List<Assignment>.unmodifiable(_assignments);
  }
}
