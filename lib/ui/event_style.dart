import 'package:flutter/material.dart';

Color eventColor(String type) {
  switch (type) {
    case 'Class':
      return const Color(0xFF5B7C99);
    case 'Exam':
      return const Color(0xFFD96C6C);
    case 'Assignment':
      return const Color(0xFF4C9A8A);
    default:
      return const Color(0xFF7A7FC7);
  }
}

IconData eventIcon(String type) {
  switch (type) {
    case 'Class':
      return Icons.school_outlined;
    case 'Exam':
      return Icons.quiz_outlined;
    case 'Assignment':
      return Icons.assignment_outlined;
    default:
      return Icons.event_outlined;
  }
}
