import 'package:flutter/material.dart';
import '../ui/event_style.dart';
import 'calendar_event.dart';

class ExamEvent extends CalendarEvent {
  ExamEvent({
    required super.id,
    required super.title,
    required super.date,
    super.isDone,
  });

  @override
  String get typeLabel => 'Exam';

  @override
  Color get color => eventColor(typeLabel);

  @override
  IconData get icon => eventIcon(typeLabel);

  @override
  String get subtitle => 'Exam';
}
