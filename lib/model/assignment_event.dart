import 'package:flutter/material.dart';
import '../ui/event_style.dart';
import 'calendar_event.dart';

class AssignmentEvent extends CalendarEvent {
  AssignmentEvent({
    required super.id,
    required super.title,
    required super.date,
    super.isDone,
  });

  @override
  String get typeLabel => 'Assignment';

  @override
  Color get color => eventColor(typeLabel);

  @override
  IconData get icon => eventIcon(typeLabel);

  @override
  String get subtitle => 'Assignment due';
}
