import 'course.dart';

// A task can be linked to a course (aggregation: the course lives on its own).
class Task {
  String id;
  String title;
  String priority; // "low", "medium" or "high"
  bool isCompleted = false;
  Course? course;

  Task(this.id, this.title, {this.priority = 'medium', this.course});
}
