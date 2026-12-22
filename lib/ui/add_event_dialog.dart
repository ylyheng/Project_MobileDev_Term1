import 'package:flutter/material.dart';
import '../model/calendar_event.dart';
import '../service/calendar_service.dart';

Future<bool> showAddEventDialog({
  required BuildContext context,
  required DateTime selectedDay,
  required CalendarService service,
}) async {
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) => AddEventDialog(
      selectedDay: selectedDay,
      service: service,
    ),
  );
  return saved ?? false;
}

class AddEventDialog extends StatefulWidget {
  final DateTime selectedDay;
  final CalendarService service;

  const AddEventDialog({
    super.key,
    required this.selectedDay,
    required this.service,
  });

  @override
  State<AddEventDialog> createState() => _AddEventDialogState();
}

class _AddEventDialogState extends State<AddEventDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  String _type = 'Event';
  int _hour = 14;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final day = widget.selectedDay;
    widget.service.addEvent(
      title: _titleController.text.trim(),
      type: _type,
      date: DateTime(day.year, day.month, day.day, _hour),
    );
    Navigator.of(context).pop(true);
  }

  DropdownMenuItem<String> _typeItem(String type) {
    final sample = CalendarEvent.create(
      id: '',
      title: '',
      type: type,
      date: widget.selectedDay,
    );
    return DropdownMenuItem(
      value: type,
      child: Row(
        children: [
          Icon(sample.icon, size: 18, color: sample.color),
          const SizedBox(width: 8),
          Text(type),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final d = widget.selectedDay;
    final dateLabel = '${days[d.weekday % 7]}, ${months[d.month - 1]} ${d.day}';

    return AlertDialog(
      title: const Text('Add Event'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              dateLabel,
              style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              textCapitalization: TextCapitalization.sentences,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Type'),
              items: [
                for (final type in CalendarEvent.types) _typeItem(type),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _type = value);
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              initialValue: _hour,
              decoration: const InputDecoration(labelText: 'Time'),
              items: [
                for (int h = 1; h <= 23; h++)
                  DropdownMenuItem(
                    value: h,
                    child: Text('${h.toString().padLeft(2, '0')}:00'),
                  ),
              ],
              onChanged: (h) {
                if (h != null) setState(() => _hour = h);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
