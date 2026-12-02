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
    Exam('Mobile Development Exam',
        DateTime.now().add(const Duration(days: 14))),
    Exam('Database Systems Exam', DateTime.now().add(const Duration(days: 21))),
  ];

  final List<Assignment> _assignments = [
    Assignment('Study planner project', 'Mobile Development',
        DateTime.now().add(const Duration(days: 7))),
    Assignment('Database design', 'Database Systems',
        DateTime.now().add(const Duration(days: 10))),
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
