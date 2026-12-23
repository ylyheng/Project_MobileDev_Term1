import 'package:flutter/material.dart';
import '../ui/event_style.dart';
import 'calendar_event.dart';

class TaskEvent extends CalendarEvent {
  TaskEvent({
    required super.id,
    required super.title,
    required super.date,
    super.isDone,
  });

  @override
  String get typeLabel => 'Task';

  @override
  Color get color => eventColor(typeLabel);

  @override
  IconData get icon => eventIcon(typeLabel);

  @override
  String get subtitle => 'Personal task';
}
