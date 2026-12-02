import 'course.dart';
import 'priority.dart';

// A task can be linked to a course (aggregation: the course lives on its own).
class Task {
  String id;
  String title;
  Priority priority;
  bool isCompleted = false;
  Course? course;

  Task(this.id, this.title, {this.priority = Priority.medium, this.course});
}
