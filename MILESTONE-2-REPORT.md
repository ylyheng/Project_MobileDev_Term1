# Velea - Milestone 2 Report

Mobile Dev Term 1 - Gen 11  
Student: Y lyheng

## 1. Overview and Scope

**Velea** is a single-screen weekly study planner built with Flutter. The scope was intentionally kept lean:

- One home screen (`PlannerPage`) — no routing package, no separate add-event page or bottom sheet.
- One abstract model (`CalendarEvent`) with four thin subclasses — no academic data layer (no courses, rooms, priority, or preloaded sample data).
- Events start empty; the student adds their own events through a dialog and filters them through a simple drawer.

## 2. Project Structure

```text
Velea - StudyPlanner/
├── lib/
│   ├── main.dart
│   ├── model/
│   │   ├── calendar_event.dart
│   │   ├── class_event.dart
│   │   ├── exam_event.dart
│   │   ├── assignment_event.dart
│   │   └── general_event.dart
│   ├── service/
│   │   └── calendar_service.dart
│   └── ui/
│       ├── add_event_dialog.dart
│       ├── event_style.dart
│       ├── planner_drawer.dart
│       ├── planner_page.dart
│       ├── week_grid.dart
│       └── week_header.dart
└── test/
    └── planner_test.dart
```

## 3. Model Layer (`CalendarEvent`)

`CalendarEvent` is an abstract base class that unifies every schedulable item. It holds the shared state (`id`, `title`, `date`, `isDone`), shared behaviour (`isSameDay()`, `toggleDone()`), a `create()` factory, and four abstract getters implemented by each subclass.

| Class | Extends | `typeLabel` | `subtitle` |
|---|---|---|---|
| `CalendarEvent` (abstract) | — | abstract | abstract |
| `ClassEvent` | `CalendarEvent` | `Class` | `Class session` |
| `ExamEvent` | `CalendarEvent` | `Exam` | `Exam` |
| `AssignmentEvent` | `CalendarEvent` | `Assignment` | `Assignment due` |
| `GeneralEvent` | `CalendarEvent` | `Event` | `Personal event` |

- **Inheritance:** all four subclasses extend `CalendarEvent` and reuse its fields and `toggleDone()`.
- **Polymorphism:** the UI calls `event.color`, `event.icon`, `event.subtitle`, `event.typeLabel`, and `event.toggleDone()` on `CalendarEvent` references; each subclass supplies its own presentation via `event_style.dart`.
- **Factory:** `CalendarEvent.create(type: ...)` returns the matching subclass, used by `CalendarService.addEvent()`.

### Class Diagram

```mermaid
classDiagram
    class CalendarEvent {
        <<abstract>>
        +String id
        +String title
        +DateTime date
        +bool isDone
        +String typeLabel*
        +Color color*
        +IconData icon*
        +String subtitle*
        +isSameDay(DateTime) bool
        +toggleDone() void
        +create(id, title, type, date)$ CalendarEvent
    }
    class ClassEvent {
        +String typeLabel
        +Color color
        +IconData icon
        +String subtitle
    }
    class ExamEvent {
        +String typeLabel
        +Color color
        +IconData icon
        +String subtitle
    }
    class AssignmentEvent {
        +String typeLabel
        +Color color
        +IconData icon
        +String subtitle
    }
    class GeneralEvent {
        +String typeLabel
        +Color color
        +IconData icon
        +String subtitle
    }
    CalendarEvent <|-- ClassEvent
    CalendarEvent <|-- ExamEvent
    CalendarEvent <|-- AssignmentEvent
    CalendarEvent <|-- GeneralEvent
```

## 4. Service Layer

- **`CalendarService`** (`lib/service/calendar_service.dart`): starts with an empty `List<CalendarEvent>` and provides:
  - `eventsForDay(day, {typeFilter = 'All'})` — filters by day and optional type, sorted chronologically.
  - `weekDays(anchor)` — returns the 7 dates (Sunday to Saturday) of the week containing `anchor`.
  - `addEvent({title, type, date})` — validates a non-blank title and a supported type, then builds the correct subclass through `CalendarEvent.create()` with a generated `ev_N` id.
  - `toggleDone(id)` — invokes the event's polymorphic `toggleDone()`.

## 5. UI Layer (`lib/ui/`)

- `main.dart`: configures `MaterialApp` with `PlannerPage` as the single home screen and a shared Material 3 theme.
- `planner_page.dart`: main screen with month title, Today / previous-week / next-week buttons, drawer, `+` button, `WeekHeader`, and `WeekGrid`. Tapping an event toggles its completion state.
- `week_header.dart`: `S M T W T F S` header with highlighted selected day and today outline.
- `week_grid.dart`: hourly (1 AM – 11 PM) scrollable 7-day grid of type-colored `CalendarEvent` blocks using polymorphic `color`, `icon`, and `subtitle`; completed events are struck through.
- `planner_drawer.dart`: simple `Drawer` to filter by `All Events`, `Classes`, `Exams`, `Assignments`, or `Events`.
- `add_event_dialog.dart`: `Form`-validated dialog to add a `CalendarEvent` with title, type, and time for the selected day.
- `event_style.dart`: shared type colors and icons used by the subclasses and drawer.

## 6. Use Case Diagram

```mermaid
usecaseDiagram
    actor Student
    rectangle "Velea - Study Planner" {
        usecase ViewWeek as "View Weekly Planner"
        usecase Navigate as "Navigate Weeks / Today / Select Day"
        usecase Filter as "Filter Events by Type"
        usecase AddEvent as "Add Event"
        usecase Validate as "Validate Event Details"
        usecase ToggleDone as "Mark Event Done / Reopen"
    }
    Student --> ViewWeek
    Student --> Navigate
    Student --> Filter
    Student --> AddEvent
    Student --> ToggleDone
    Navigate ..> ViewWeek : <<extend>>
    Filter ..> ViewWeek : <<extend>>
    AddEvent ..> Validate : <<include>>
```

| Use Case | Description |
|---|---|
| View Weekly Planner | Displays the 7-day hourly grid with type-colored `CalendarEvent` blocks. |
| Navigate Weeks / Today / Select Day | Moves to the previous/next week, jumps back to today, or selects a day in the week header. |
| Filter Events by Type | Opens the drawer and filters the grid to All Events, Classes, Exams, Assignments, or Events. |
| Add Event | Opens the `+` dialog to enter a title, type, and time for the selected day. |
| Validate Event Details | `<<include>>` in Add Event: requires a non-blank title and a valid type before saving. |
| Mark Event Done / Reopen | Taps an event block to toggle its `isDone` state (strikethrough when done). |

## 7. Testing

`test/planner_test.dart` contains 10 unit and widget tests covering:

- Empty initial event list
- `CalendarEvent.create()` factory and subclass types/labels
- `eventsForDay()` day/type filtering and chronological sorting
- `weekDays()` Sunday–Saturday range
- `addEvent()` validation, id generation, and subclass creation
- `toggleDone()` polymorphic completion
- Widget: grid display and tap-to-complete strikethrough
- Widget: drawer type filtering
- Widget: add-event dialog form validation and saving
- Widget: week navigation

## 8. How to Run

```bash
flutter pub get
flutter run
flutter test
flutter analyze
```
