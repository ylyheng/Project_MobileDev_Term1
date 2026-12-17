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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Event')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButton<String>(
                value: _type,
                isExpanded: true,
                items: const [
                  DropdownMenuItem(value: 'Task', child: Text('Task')),
                  DropdownMenuItem(value: 'Assignment', child: Text('Assignment')),
                  DropdownMenuItem(value: 'Exam', child: Text('Exam')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _type = v);
                },
              ),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButton<Course?>(
                value: _course,
                isExpanded: true,
                items: [
                  const DropdownMenuItem<Course?>(
                    value: null,
                    child: Text('No Course'),
                  ),
                  for (final c in widget.courses)
                    DropdownMenuItem<Course?>(value: c, child: Text(c.name)),
                ],
                onChanged: (c) => setState(() => _course = c),
              ),
              DropdownButton<int>(
                value: _hour,
                isExpanded: true,
                items: [
                  for (final h in [8, 10, 12, 14, 16, 18, 20])
                    DropdownMenuItem(
                      value: h,
                      child: Text('${h.toString().padLeft(2, '0')}:00'),
                    ),
                ],
                onChanged: (h) {
                  if (h != null) setState(() => _hour = h);
                },
              ),
              if (_type != 'Exam')
                DropdownButton<Priority>(
                  value: _priority,
                  isExpanded: true,
                  items: [
                    for (final p in Priority.values)
                      DropdownMenuItem(value: p, child: Text(p.name)),
                  ],
                  onChanged: (p) {
                    if (p != null) setState(() => _priority = p);
                  },
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: const Text('Save Event'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
