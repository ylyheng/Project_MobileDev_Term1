import 'package:flutter/material.dart';
import 'assignment_event.dart';
import 'class_event.dart';
import 'exam_event.dart';
import 'general_event.dart';

abstract class CalendarEvent {
  static const List<String> types = ['Event', 'Class', 'Exam', 'Assignment'];

  String id;
  String title;
  DateTime date;
  bool isDone;

  CalendarEvent({
    required this.id,
    required this.title,
    required this.date,
    this.isDone = false,
  });

  String get typeLabel;
  Color get color;
  IconData get icon;
  String get subtitle;

  factory CalendarEvent.create({
    required String id,
    required String title,
    required String type,
    required DateTime date,
  }) {
    switch (type) {
      case 'Class':
        return ClassEvent(id: id, title: title, date: date);
      case 'Exam':
        return ExamEvent(id: id, title: title, date: date);
      case 'Assignment':
        return AssignmentEvent(id: id, title: title, date: date);
      default:
        return GeneralEvent(id: id, title: title, date: date);
    }
  }

  bool isSameDay(DateTime other) {
    return date.year == other.year &&
        date.month == other.month &&
        date.day == other.day;
  }

  void toggleDone() {
    isDone = !isDone;
  }
}
