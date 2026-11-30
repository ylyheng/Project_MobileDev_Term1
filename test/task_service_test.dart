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
  });

  // ---------- NORMAL CASES ----------
  test('NORMAL: add a valid task linked to a course', () {
    Task task = service.addTask('Milestone 2', tomorrow, courseId: 'c1');
    expect(student.tasks.length, 1);
    expect(task.course!.name, 'Mobile Dev');
  });

  test('NORMAL: completing one task does not change another', () {
    Task a = service.addTask('A', tomorrow);
    Task b = service.addTask('B', tomorrow);
    service.toggleComplete(a.id);
    expect(a.isCompleted, true);
    expect(b.isCompleted, false);
  });

  test('NORMAL: delete a task after confirmation', () {
    Task a = service.addTask('A', tomorrow);
    service.deleteTask(a.id, true);
    expect(student.tasks.isEmpty, true);
  });

  test('NORMAL: get tasks of one course', () {
    service.addTask('A', tomorrow, courseId: 'c1');
    service.addTask('B', tomorrow);
    expect(service.tasksForCourse('c1').length, 1);
  });

  // ---------- INVALID CASES ----------
  test('INVALID: blank title is rejected', () {
    expect(() => service.addTask('   ', tomorrow), throwsException);
    expect(student.tasks.isEmpty, true);
  });

  test('INVALID: due date in the past is rejected', () {
    DateTime yesterday = DateTime.now().subtract(const Duration(days: 1));
    expect(() => service.addTask('Late', yesterday), throwsException);
  });

  test('INVALID: course that does not exist is rejected', () {
    expect(() => service.addTask('A', tomorrow, courseId: 'nope'),
        throwsException);
  });

  test('INVALID: delete without confirmation keeps the task', () {
    Task a = service.addTask('A', tomorrow);
    expect(() => service.deleteTask(a.id, false), throwsException);
    expect(student.tasks.length, 1);
  });

  // ---------- BOUNDARY / SPECIAL CASES ----------
  test('BOUNDARY: task due today is accepted', () {
    Task task = service.addTask('Today', DateTime.now());
    expect(task.title, 'Today');
  });

  test('SPECIAL: filter with no match gives empty list', () {
    service.addTask('A', tomorrow);
    expect(service.filterByStatus(true).isEmpty, true);
  });

  // ---------- EDIT TASK (US-3) ----------
  test('NORMAL: edit a task and see the updated info', () {
    Task a = service.addTask('Old', tomorrow);
    service.editTask(a.id, title: '  New  ', priority: 'high', courseId: 'c1');
    expect(a.title, 'New');
    expect(a.priority, 'high');
    expect(a.course!.id, 'c1');
  });

  test('INVALID: edit with blank title keeps the old task', () {
    Task a = service.addTask('Keep', tomorrow);
    expect(() => service.editTask(a.id, title: ' ', priority: 'high'),
        throwsException);
    expect(a.title, 'Keep');
    expect(a.priority, 'medium');
  });

  test('INVALID: edit with past due date is rejected', () {
    Task a = service.addTask('A', tomorrow);
    DateTime yesterday = DateTime.now().subtract(const Duration(days: 1));
    expect(() => service.editTask(a.id, dueDate: yesterday), throwsException);
  });

  test('INVALID: edit a task that does not exist', () {
    expect(() => service.editTask('nope', title: 'X'), throwsException);
  });

  // ---------- FILTER BY PRIORITY (US-1) ----------
  test('NORMAL: filter tasks by priority', () {
    service.addTask('A', tomorrow, priority: 'high');
    service.addTask('B', tomorrow, priority: 'low');
    expect(service.filterByPriority('high').length, 1);
  });

  test('SPECIAL: priority filter with no match gives empty list', () {
    service.addTask('A', tomorrow, priority: 'low');
    expect(service.filterByPriority('high').isEmpty, true);
  });

  test('INVALID: unknown priority is rejected', () {
    expect(() => service.addTask('A', tomorrow, priority: 'urgent'),
        throwsException);
    expect(() => service.filterByPriority('urgent'), throwsException);
  });
}
