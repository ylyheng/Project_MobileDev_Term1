import 'package:flutter/material.dart';
import '../model/calendar_event.dart';

class EventDetailSheet extends StatelessWidget {
  final CalendarEvent event;
  final VoidCallback onToggleDone;
  final VoidCallback onDelete;

  const EventDetailSheet({
    super.key,
    required this.event,
    required this.onToggleDone,
    required this.onDelete,
  });

  Color _typeColor(String type) {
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

  IconData _typeIcon(String type) {
    switch (type) {
      case 'Class':
        return Icons.school_outlined;
      case 'Exam':
        return Icons.quiz_outlined;
      case 'Assignment':
        return Icons.assignment_outlined;
      default:
        return Icons.check_circle_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _typeColor(event.typeLabel);
    final meta = [
      event.typeLabel,
      if (event.course != null) event.course!.name,
      event.subtitle,
    ].join(' · ');

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD7DCE2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(_typeIcon(event.typeLabel), color: color, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F2933),
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        meta,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Divider(height: 1),
            const SizedBox(height: 8),
            if (event.canComplete)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F6F2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    event.isDone ? Icons.refresh_rounded : Icons.check_rounded,
                    color: const Color(0xFF4C8A67),
                    size: 20,
                  ),
                ),
                title: Text(
                  event.isDone ? 'Reopen' : 'Mark Done',
                  style: const TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF2C3A47)),
                ),
                onTap: () {
                  onToggleDone();
                  Navigator.of(context).pop();
                },
              ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFBEAEA),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.delete_outline_rounded,
                    color: Color(0xFFD96C6C), size: 20),
              ),
              title: const Text(
                'Delete',
                style: TextStyle(color: Color(0xFFD96C6C), fontWeight: FontWeight.w500),
              ),
              onTap: () {
                onDelete();
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
