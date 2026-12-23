import 'package:flutter/material.dart';
import '../model/calendar_event.dart';

class DayEventsSheet extends StatefulWidget {
  final DateTime day;
  final List<CalendarEvent> events;
  final ValueChanged<CalendarEvent> onToggleEvent;

  const DayEventsSheet({
    super.key,
    required this.day,
    required this.events,
    required this.onToggleEvent,
  });

  @override
  State<DayEventsSheet> createState() => _DayEventsSheetState();
}

class _DayEventsSheetState extends State<DayEventsSheet> {
  static const _weekdays = [
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];
  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  Widget build(BuildContext context) {
    final day = widget.day;
    final dateLabel = '${_months[day.month - 1]} ${day.day}';

    return FractionallySizedBox(
      heightFactor: 0.82,
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      '${day.day} ${_weekdays[day.weekday % 7]}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const Divider(),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(dateLabel),
                ),
                Expanded(
                  child: widget.events.isEmpty
                      ? const Center(
                          child: Text('No tasks or exams on this day'))
                      : ListView(
                          children: [
                            for (final event in widget.events)
                              ListTile(
                                leading: Text(
                                  '${event.date.hour.toString().padLeft(2, '0')}:00',
                                ),
                                title: Text(event.title),
                                subtitle: Text(event.typeLabel),
                                trailing: Checkbox(
                                  value: event.isDone,
                                  onChanged: (_) {
                                    widget.onToggleEvent(event);
                                    setState(() {});
                                  },
                                ),
                              ),
                          ],
                        ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => Navigator.of(context).pop(true),
                    icon: const Icon(Icons.add),
                    label: Text('Add on $dateLabel'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
