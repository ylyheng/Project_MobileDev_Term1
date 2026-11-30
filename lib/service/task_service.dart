import '../model/course.dart';
import '../model/student.dart';
import '../model/task.dart';

class TaskService {
  Student student;
  int _counter = 0;

  TaskService(this.student);

  // Operation 1: add a task (business rules inside)
  Task addTask(String title, DateTime dueDate,
      {String priority = 'medium', String? courseId}) {
    // Rule 1: title cannot be blank
    if (title.trim().isEmpty) {
      throw Exception('Title cannot be blank');
    }

    // Rule 2: due date cannot be in the past (today is OK)
    if (_isPast(dueDate)) {
      throw Exception('Due date cannot be in the past');
    }

    // Rule 3: priority must be valid
    _checkPriority(priority);

    // Rule 4: if a course is given, it must exist (uses Student + Course + Task)
    Course? course;
    if (courseId != null) {
      course = _findCourse(courseId);
    }

    _counter++;
    Task task = Task('t$_counter', title.trim(), dueDate,
        priority: priority, course: course);
    student.tasks.add(task);
    return task;
  }

  // Operation 1b: edit a task (only the fields you pass are changed)
  // Validation runs first, so a bad edit never changes the task.
  Task editTask(String taskId,
      {String? title, DateTime? dueDate, String? priority, String? courseId}) {
    Task task = _findTask(taskId);

    if (title != null && title.trim().isEmpty) {
      throw Exception('Title cannot be blank');
    }
    if (dueDate != null && _isPast(dueDate)) {
      throw Exception('Due date cannot be in the past');
    }
    if (priority != null) _checkPriority(priority);

    Course? course;
    if (courseId != null) {
      course = _findCourse(courseId);
    }

    if (title != null) task.title = title.trim();
    if (dueDate != null) task.dueDate = dueDate;
    if (priority != null) task.priority = priority;
    if (course != null) task.course = course;
    return task;
  }

  // Operation 2: complete or reopen a task
  void toggleComplete(String taskId) {
    Task task = _findTask(taskId);
    task.isCompleted = !task.isCompleted;
  }

  // Operation 3: delete a task (must be confirmed)
  void deleteTask(String taskId, bool confirmed) {
    if (!confirmed) {
      throw Exception('Deletion must be confirmed');
    }
    Task task = _findTask(taskId);
    student.tasks.remove(task);
  }

  // Operation 4: get all tasks of one course (uses Student + Task + Course)
  List<Task> tasksForCourse(String courseId) {
    List<Task> matchingTasks = [];

    for (Task task in student.tasks) {
      if (task.course != null && task.course!.id == courseId) {
        matchingTasks.add(task);
      }
    }

    return matchingTasks;
  }

  // Operation 5: filter by completed status
  List<Task> filterByStatus(bool completed) {
    List<Task> matchingTasks = [];

    for (Task task in student.tasks) {
      if (task.isCompleted == completed) {
        matchingTasks.add(task);
      }
    }

    return matchingTasks;
  }

  // Operation 6: filter by priority ("low", "medium" or "high")
  List<Task> filterByPriority(String priority) {
    _checkPriority(priority);
    List<Task> matchingTasks = [];

    for (Task task in student.tasks) {
      if (task.priority == priority) {
        matchingTasks.add(task);
      }
    }

    return matchingTasks;
  }

  bool _isPast(DateTime date) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime due = DateTime(date.year, date.month, date.day);
    return due.isBefore(today);
  }

  void _checkPriority(String priority) {
    if (priority != 'low' && priority != 'medium' && priority != 'high') {
      throw Exception('Priority must be low, medium or high');
    }
  }

  Course _findCourse(String courseId) {
    for (Course c in student.courses) {
      if (c.id == courseId) return c;
    }
    throw Exception('Course not found');
  }

  Task _findTask(String taskId) {
    for (Task t in student.tasks) {
      if (t.id == taskId) return t;
    }
    throw Exception('Task not found');
  }
}
