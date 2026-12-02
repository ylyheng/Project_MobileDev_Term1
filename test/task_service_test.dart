import 'package:flutter_test/flutter_test.dart';
import 'package:velea/model/course.dart';
import 'package:velea/model/student.dart';
import 'package:velea/model/task.dart';
import 'package:velea/service/task_service.dart';

void main() {
  Student student = Student('Lyheng');
  TaskService service = TaskService(student);
  DateTime tomorrow = DateTime.now().add(const Duration(days: 1));

  setUp(() {
    student = Student('Lyheng');
    student.courses.add(Course('c1', 'Mobile Dev', 'Monday', '08:00', '10:00'));
    service = TaskService(student);
    tomorrow = DateTime.now().add(const Duration(days: 1));
  });

  test('adds a task and links it to an existing course', () {
    Task task = service.addTask('Milestone 2', tomorrow, courseId: 'c1');

    expect(student.tasks.length, 1);
    expect(task.title, 'Milestone 2');
    expect(task.course!.name, 'Mobile Dev');
    expect(service.tasksForCourse('c1').length, 1);
  });

  test('rejects a blank title, past date, and unknown course', () {
    DateTime yesterday = DateTime.now().subtract(const Duration(days: 1));

    expect(() => service.addTask('   ', tomorrow), throwsException);
    expect(() => service.addTask('Late', yesterday), throwsException);
    expect(
        () => service.addTask('Task', tomorrow, courseId: 'unknown'),
        throwsException);
    expect(student.tasks.isEmpty, true);
  });

  test('accepts a task due today', () {
    Task task = service.addTask('Today', DateTime.now());

    expect(task.title, 'Today');
  });

  test('edits a task and keeps it unchanged when an edit is invalid', () {
    Task task = service.addTask('Old title', tomorrow);

    service.editTask(task.id, title: 'New title', priority: 'high');
    expect(task.title, 'New title');
    expect(task.priority, 'high');

    DateTime yesterday = DateTime.now().subtract(const Duration(days: 1));
    expect(() => service.editTask(task.id, dueDate: yesterday), throwsException);
    expect(task.title, 'New title');
    expect(task.dueDate, tomorrow);
  });

  test('completes tasks and filters by status and priority', () {
    Task highPriorityTask =
        service.addTask('Important', tomorrow, priority: 'high');
    Task lowPriorityTask =
        service.addTask('Other', tomorrow, priority: 'low');

    service.toggleComplete(highPriorityTask.id);

    expect(highPriorityTask.isCompleted, true);
    expect(lowPriorityTask.isCompleted, false);
    expect(service.filterByStatus(true), [highPriorityTask]);
    expect(service.filterByPriority('high'), [highPriorityTask]);
  });

  test('requires confirmation before deleting a task', () {
    Task task = service.addTask('Keep until confirmed', tomorrow);

    expect(() => service.deleteTask(task.id, false), throwsException);
    expect(student.tasks.length, 1);

    service.deleteTask(task.id, true);
    expect(student.tasks.isEmpty, true);
  });
}
