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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(
              event.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              event.course != null
                  ? '${event.typeLabel} • ${event.course!.name} • ${event.subtitle}'
                  : '${event.typeLabel} • ${event.subtitle}',
            ),
          ),
          if (event.canComplete)
            ListTile(
              leading: const Icon(Icons.check),
              title: Text(event.isDone ? 'Reopen' : 'Mark Done'),
              onTap: () {
                onToggleDone();
                Navigator.of(context).pop();
              },
            ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.redAccent),
            title: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
            onTap: () {
              onDelete();
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
