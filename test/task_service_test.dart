import 'package:flutter_test/flutter_test.dart';
import 'package:velea/model/course.dart';
import 'package:velea/model/student.dart';
import 'package:velea/model/task.dart';
import 'package:velea/service/task_service.dart';

void main() {
  Student student = Student('Lyheng');
  TaskService service = TaskService(student);

  setUp(() {
    student = Student('Lyheng');
    student.courses.add(Course('c1', 'Mobile Dev', 'Monday', '08:00', '10:00'));
    service = TaskService(student);
  });

  test('adds a task and links it to an existing course', () {
    Task task = service.addTask('Milestone 2', courseId: 'c1');

    expect(student.tasks.length, 1);
    expect(task.title, 'Milestone 2');
    expect(task.course!.name, 'Mobile Dev');
    expect(service.tasksForCourse('c1').length, 1);
  });

  test('rejects a blank title, invalid priority, and unknown course', () {
    expect(() => service.addTask('   '), throwsException);
    expect(() => service.addTask('Task', priority: 'urgent'), throwsException);
    expect(
        () => service.addTask('Task', courseId: 'unknown'), throwsException);
    expect(student.tasks.isEmpty, true);
  });

  test('edits a task and keeps it unchanged when an edit is invalid', () {
    Task task = service.addTask('Old title');

    service.editTask(task.id, title: 'New title', priority: 'high');
    expect(task.title, 'New title');
    expect(task.priority, 'high');

    expect(() => service.editTask(task.id, title: ' '), throwsException);
    expect(task.title, 'New title');
    expect(task.priority, 'high');
  });

  test('completes tasks and filters by status and priority', () {
    Task highPriorityTask = service.addTask('Important', priority: 'high');
    Task lowPriorityTask = service.addTask('Other', priority: 'low');

    service.toggleComplete(highPriorityTask.id);

    expect(highPriorityTask.isCompleted, true);
    expect(lowPriorityTask.isCompleted, false);
    expect(service.filterByStatus(true), [highPriorityTask]);
    expect(service.filterByPriority('high'), [highPriorityTask]);
  });

  test('requires confirmation before deleting a task', () {
    Task task = service.addTask('Keep until confirmed');

    expect(() => service.deleteTask(task.id, false), throwsException);
    expect(student.tasks.length, 1);

    service.deleteTask(task.id, true);
    expect(student.tasks.isEmpty, true);
  });
}
