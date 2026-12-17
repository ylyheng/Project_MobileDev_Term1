import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../model/calendar_event.dart';
import '../model/student.dart';
import '../service/academic_data_service.dart';
import '../service/calendar_service.dart';
import 'event_detail_sheet.dart';
import 'planner_drawer.dart';
import 'week_grid.dart';
import 'week_header.dart';

class PlannerPage extends StatefulWidget {
  final Student? student;
  final CalendarService? service;
  final DateTime? initialDate;

  const PlannerPage({
    super.key,
    this.student,
    this.service,
    this.initialDate,
  });

  @override
  State<PlannerPage> createState() => _PlannerPageState();
}

class _PlannerPageState extends State<PlannerPage> {
  late Student _student;
  late CalendarService _service;
  late DateTime _selectedDay;
  String _typeFilter = 'All';

  final List<String> _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  @override
  void initState() {
    super.initState();
    final base = widget.initialDate ?? DateTime.now();
    _selectedDay = DateTime(base.year, base.month, base.day);
    _student = widget.student ??
        AcademicDataService().createSampleStudent(referenceDate: _selectedDay);
    _service = widget.service ?? CalendarService(_student);
  }

  Future<void> _openAddPage() async {
    final newEvent = await context.push<CalendarEvent>(
      '/add',
      extra: _selectedDay,
    );

    if (newEvent != null) {
      setState(() => _service.addEvent(newEvent));
    }
  }

  void _openEventDetail(CalendarEvent event) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1E1F24),
      builder: (_) => EventDetailSheet(
        event: event,
        onToggleDone: () => setState(() => _service.toggleDone(event.id)),
        onDelete: () => setState(() => _service.deleteEvent(event.id, true)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final week = _service.weekDays(_selectedDay);
    final monthName = _months[_selectedDay.month - 1];

    return Scaffold(
      drawer: PlannerDrawer(
        studentName: _student.name,
        selectedFilter: _typeFilter,
        onSelectFilter: (value) => setState(() => _typeFilter = value),
      ),
      appBar: AppBar(
        title: Text(_typeFilter == 'All' ? monthName : '$monthName • $_typeFilter'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined),
            onPressed: () {
              final now = DateTime.now();
              setState(() {
                _selectedDay = DateTime(now.year, now.month, now.day);
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () => setState(() {
              _selectedDay = _selectedDay.subtract(const Duration(days: 7));
            }),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () => setState(() {
              _selectedDay = _selectedDay.add(const Duration(days: 7));
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddPage,
        backgroundColor: const Color(0xFFA8C7FA),
        foregroundColor: const Color(0xFF062E6F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          WeekHeader(
            week: week,
            selectedDay: _selectedDay,
            onSelectDay: (day) => setState(() => _selectedDay = day),
          ),
          Expanded(
            child: WeekGrid(
              week: week,
              service: _service,
              typeFilter: _typeFilter,
              onTapEvent: _openEventDetail,
            ),
          ),
        ],
      ),
    );
  }
}
