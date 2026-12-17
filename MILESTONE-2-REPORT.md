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
│   │   ├── calendar_event.dart
│   │   ├── class_session.dart
│   │   ├── course.dart
│   │   ├── exam.dart
│   │   ├── priority.dart
│   │   ├── student.dart
│   │   └── task.dart
│   ├── service/
│   │   ├── academic_data_service.dart
│   │   └── calendar_service.dart
│   └── ui/
│       ├── add_event_page.dart
│       ├── event_detail_sheet.dart
│       ├── planner_drawer.dart
│       ├── planner_page.dart
│       ├── week_grid.dart
│       └── week_header.dart
└── test/
    ├── calendar_service_test.dart
    └── unified_planner_ui_test.dart
```

## 2. Unified Model Layer (`CalendarEvent`)

All schedulable items inherit from the abstract `CalendarEvent` base class and are stored together in `Student.events`:

| Class | Extends | Main data |
|---|---|---|
| `CalendarEvent` (abstract) | — | `id`, `title`, `date`, `course`, `typeLabel`, `subtitle`, `canComplete`, `isDone`, `toggleDone()` |
| `ClassSession` | `CalendarEvent` | `endTimeText`, `room` |
| `Exam` | `CalendarEvent` | `room` |
| `Assignment` | `CalendarEvent` | `priority`, `isCompleted` |
| `Task` | `CalendarEvent` | `priority`, `isCompleted` |
| `Course` | — | `id`, `name`, `day`, `startTime`, `endTime`, `room`, `toSession()` |
| `Student` | — | `name`, `courses`, unified `List<CalendarEvent> events` |

## 3. Services

- **`CalendarService`**: Uses simple loops and chronological sorting (`eventsForDay`, `weekDays`, `pendingCountForDay`, `addEvent`, `toggleDone`, `deleteEvent`).
- **`AcademicDataService`**: Creates a sample `Student` with courses, weekly `ClassSession`s, `Exam`s, `Assignment`s, and `Task`s in `student.events`.

## 4. Merged UI (`lib/ui/`)

- `main.dart`: Configures `MaterialApp.router` with `GoRouter` (`/` for `PlannerPage`, `/add` for `AddEventPage`).
- `planner_page.dart`: Main screen with month title, today button, week navigation, drawer, and `+` button (`context.push('/add')`).
- `planner_drawer.dart`: Navigation `Drawer` to filter by `All Events`, `Classes`, `Exams`, `Assignments`, or `Tasks`.
- `week_header.dart`: `S M T W T F S` header with highlighted selected day.
- `week_grid.dart`: Hourly week grid displaying `ClassSession`, `Exam`, `Assignment`, and `Task` blocks together.
- `add_event_page.dart`: Screen navigated via `GoRouter` (`context.push('/add')`) using `Form` validation (`GlobalKey<FormState>`) to add a `Task`, `Assignment`, or `Exam` and return it with `context.pop`.
- `event_detail_sheet.dart`: Bottom sheet opened via `showModalBottomSheet()` to view details, mark complete, or delete an event.
