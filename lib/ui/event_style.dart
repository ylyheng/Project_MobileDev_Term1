import 'package:flutter/material.dart';

Color eventColor(String type) {
  switch (type) {
    case 'Exam':
      return const Color(0xFFD96C6C);
    default:
      return const Color(0xFF7A7FC7);
  }
}

IconData eventIcon(String type) {
  switch (type) {
    case 'Exam':
      return Icons.quiz_outlined;
    default:
      return Icons.check_circle_outline;
  }
}
