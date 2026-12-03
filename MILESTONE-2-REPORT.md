# Velea - Milestone 2 Report

Mobile Dev Term 1 - Gen 11  
Student: Y lyheng

## 1. Project Structure

```text
Velea - StudyPlanner/
├── lib/
│   ├── main.dart
│   ├── model/
│   │   ├── assignment.dart
│   │   ├── course.dart
│   │   ├── exam.dart
│   │   ├── priority.dart
│   │   ├── student.dart
│   │   └── task.dart
│   └── service/
│       ├── academic_data_service.dart
│       └── task_service.dart
└── test/
    └── task_service_test.dart
```

- `model/` contains the classes used to store project data.
- `service/` contains sample academic data and task operations.
- `test/` contains tests for task operations.
- `main.dart` starts the Flutter app.

## 2. Model Layer

| Class | Purpose | Main data |
|---|---|---|
| `Student` | Represents a student | name, courses, tasks |
| `Course` | Represents a subject and class time | id, name, day, start time, end time, optional room, exams |
| `Exam` | Represents an exam | title, date |
| `Priority` | Sets one of the allowed task priorities | low, medium, high |
| `Task` | Represents a student's to-do task | id, title, priority, completion status, optional course |
| `Assignment` | Represents an academic assignment | title, course name, due date |

### Relationships

- **Composition — `Student` to `Task`:** A student has a list of tasks, and the model treats those tasks as belonging to that student.
- **Aggregation — `Student` to `Course`:** A student has a list of courses, but courses can exist independently of a particular student.
- **Composition — `Course` to `Exam`:** A course has a list of exams, and the model treats those exams as belonging to that course.
- **Aggregation/optional association — `Task` to `Course`:** A task can refer to a course, but the course is optional and exists independently of the task.
- A task uses the `Priority` enum so only `low`, `medium`, or `high` can be selected.
- An `Assignment` stores its course name as text; it does not hold a reference to a `Course` object.


## 3. Task Service

`TaskService` receives a `Student` and manages that student's tasks.

| Operation | Description |
|---|---|
| `addTask` | Adds a task, optionally linked to a course. |
| `editTask` | Updates the fields provided for an existing task. |
| `toggleComplete` | Completes an incomplete task or reopens a completed task. |
| `deleteTask` | Deletes a task only when deletion is confirmed. |
| `tasksForCourse` | Returns tasks linked to a selected course. |
| `filterByStatus` | Returns completed or incomplete tasks. |
| `filterByPriority` | Returns tasks with the selected priority. |

### Task rules

- A task title cannot be blank.
- Priority is a `Priority` enum value: `low`, `medium`, or `high`.
- A selected course must exist.
- The same title and priority rules are checked when editing.
- Deletion requires confirmation.

## 4. Sample Academic Data

`AcademicDataService` provides sample records for:

- Three classes in the timetable, including a class with no room listed.
- Two exams with upcoming dates.
- Two assignments with upcoming due dates.

The service provides methods to get the timetable, exams, and assignments. The returned lists cannot be changed through those methods.

The sample timetable, exams, and assignments are stored in separate lists. The sample exams are not linked to specific `Course` objects, and assignments refer to a course by name rather than by a `Course` object.

## 5. Tests

The task service test file contains seven tests:

| Test | What it checks |
|---|---|
| Add task | Adds a task linked to an existing course and finds it by course. |
| Invalid task details | Rejects a blank title and unknown course. |
| Edit task | Updates task details and rejects a blank title. |
| Complete and filter | Completes one task and filters tasks by status and priority. |
| Reopen task | Reopens a completed task. |
| No matching tasks | Returns empty lists when no task matches a filter. |
| Confirm deletion | Keeps a task when deletion is not confirmed and deletes it when confirmed. |

## 6. Current App Screen

`main.dart` currently displays the app title. The task and academic-data services are not connected to screens yet, so their data is not displayed in the running app.
