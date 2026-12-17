import 'calendar_event.dart';
import 'course.dart';

// A student owns one unified list of CalendarEvents (composition)
// and is enrolled in Courses (aggregation).
class Student {
  String name;
  List<Course> courses = [];
  List<CalendarEvent> events = [];

  Student(this.name);
}
