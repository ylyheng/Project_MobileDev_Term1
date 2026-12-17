import 'class_session.dart';

class Course {
  String id;
  String name;
  String day; // e.g. "Monday"
  String startTime; // e.g. "08:00"
  String endTime; // e.g. "10:00"
  String? room;

  Course(
    this.id,
    this.name,
    this.day,
    this.startTime,
    this.endTime, {
    this.room,
  });

  int get weekday {
    const days = {
      'monday': DateTime.monday,
      'tuesday': DateTime.tuesday,
      'wednesday': DateTime.wednesday,
      'thursday': DateTime.thursday,
      'friday': DateTime.friday,
      'saturday': DateTime.saturday,
      'sunday': DateTime.sunday,
    };
    return days[day.toLowerCase()] ?? DateTime.monday;
  }

  ClassSession toSession(DateTime targetDay, {String? id}) {
    final parts = startTime.split(':');
    final hour = int.tryParse(parts[0]) ?? 8;
    final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

    return ClassSession(
      id: id ?? 'cls_${this.id}_${targetDay.day}',
      title: name,
      date: DateTime(targetDay.year, targetDay.month, targetDay.day, hour, minute),
      endTimeText: endTime,
      course: this,
      room: room,
    );
  }
}
