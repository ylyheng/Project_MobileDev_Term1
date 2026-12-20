import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../model/assignment.dart';
import '../model/calendar_event.dart';
import '../model/course.dart';
import '../model/exam.dart';
import '../model/priority.dart';
import '../model/task.dart';
import '../service/calendar_service.dart';

class AddEventPage extends StatefulWidget {
  final CalendarService service;
  final DateTime selectedDay;
  final List<Course> courses;

  const AddEventPage({
    super.key,
    required this.service,
    required this.selectedDay,
    required this.courses,
  });

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();

  String _type = 'Task';
  int _hour = 14;
  Priority _priority = Priority.medium;
  Course? _course;

  @override
  void initState() {
    super.initState();
    if (widget.courses.isNotEmpty) {
      _course = widget.courses.first;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final title = _titleController.text.trim();
    final date = DateTime(
      widget.selectedDay.year,
      widget.selectedDay.month,
      widget.selectedDay.day,
      _hour,
      0,
    );

    CalendarEvent event;
    if (_type == 'Exam') {
      event = Exam(
        id: widget.service.nextId('ex'),
        title: title,
        date: date,
        course: _course,
      );
    } else if (_type == 'Assignment') {
      event = Assignment(
        id: widget.service.nextId('asg'),
        title: title,
        dueDate: date,
        course: _course,
        priority: _priority,
      );
    } else {
      event = Task(
        widget.service.nextId('tsk'),
        title,
        date: date,
        course: _course,
        priority: _priority,
      );
    }

    context.pop(event);
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return '${days[d.weekday % 7]}, ${months[d.month - 1]} ${d.day}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Event')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                _formatDate(widget.selectedDay),
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'What do you need to do?',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _type,
                decoration: const InputDecoration(labelText: 'Type'),
                items: const [
                  DropdownMenuItem(value: 'Task', child: Text('Task')),
                  DropdownMenuItem(value: 'Assignment', child: Text('Assignment')),
                  DropdownMenuItem(value: 'Exam', child: Text('Exam')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _type = value);
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Course?>(
                value: _course,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Course'),
                items: [
                  const DropdownMenuItem<Course?>(
                    value: null,
                    child: Text('No course'),
                  ),
                  for (final c in widget.courses)
                    DropdownMenuItem<Course?>(value: c, child: Text(c.name)),
                ],
                onChanged: (c) => setState(() => _course = c),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _hour,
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
              if (_type != 'Exam') ...[
                const SizedBox(height: 16),
                DropdownButtonFormField<Priority>(
                  value: _priority,
                  decoration: const InputDecoration(labelText: 'Priority'),
                  items: [
                    for (final p in Priority.values)
                      DropdownMenuItem(
                        value: p,
                        child: Text('${p.name[0].toUpperCase()}${p.name.substring(1)}'),
                      ),
                  ],
                  onChanged: (p) {
                    if (p != null) setState(() => _priority = p);
                  },
                ),
              ],
              const SizedBox(height: 28),
              SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: _save,
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Save Event'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
