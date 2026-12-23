import 'package:flutter/material.dart';
import 'exam_event.dart';
import 'task_event.dart';

abstract class CalendarEvent {
  static const List<String> types = ['Task', 'Exam'];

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
      case 'Exam':
        return ExamEvent(id: id, title: title, date: date);
      default:
        return TaskEvent(id: id, title: title, date: date);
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
