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
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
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

  String _formatDate(DateTime day) {
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    const months = [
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
    return '${days[day.weekday % 7]}, ${months[day.month - 1]} ${day.day}';
  }

  void _selectDay(DateTime day) {
    final selected = DateTime(day.year, day.month, day.day);
    setState(() => _selectedDay = selected);

    final events = _service.eventsForDay(selected, typeFilter: _typeFilter);
    final pending = _service.pendingCountForDay(selected);
    final String message;
    if (events.isEmpty) {
      message = '${_formatDate(selected)} · No events';
    } else {
      final countLabel = '${events.length} ${events.length == 1 ? 'event' : 'events'}';
      final pendingLabel = pending > 0 ? ' · $pending pending' : '';
      message = '${_formatDate(selected)} · $countLabel$pendingLabel';
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
  }

  void _openEventDetail(CalendarEvent event) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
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
    final theme = Theme.of(context);

    return Scaffold(
      drawer: PlannerDrawer(
        studentName: _student.name,
        selectedFilter: _typeFilter,
        onSelectFilter: (value) => setState(() => _typeFilter = value),
      ),
      appBar: AppBar(
        titleSpacing: 4,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(monthName),
            if (_typeFilter != 'All')
              Text(
                _typeFilter,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.primary,
                ),
              ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Today',
            icon: const Icon(Icons.calendar_today_outlined),
            onPressed: () {
              final now = DateTime.now();
              setState(() {
                _selectedDay = DateTime(now.year, now.month, now.day);
              });
            },
          ),
          IconButton(
            tooltip: 'Previous week',
            icon: const Icon(Icons.chevron_left),
            onPressed: () => setState(() {
              _selectedDay = _selectedDay.subtract(const Duration(days: 7));
            }),
          ),
          IconButton(
            tooltip: 'Next week',
            icon: const Icon(Icons.chevron_right),
            onPressed: () => setState(() {
              _selectedDay = _selectedDay.add(const Duration(days: 7));
            }),
          ),
          const SizedBox(width: 4),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddPage,
        tooltip: 'Add event',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          WeekHeader(
            week: week,
            selectedDay: _selectedDay,
            onSelectDay: _selectDay,
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: WeekGrid(
                week: week,
                service: _service,
                typeFilter: _typeFilter,
                onTapEvent: _openEventDetail,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
