import 'package:flutter/material.dart';
import '../model/calendar_event.dart';
import '../service/calendar_service.dart';
import 'add_event_dialog.dart';
import 'planner_drawer.dart';
import 'week_grid.dart';
import 'week_header.dart';

class PlannerPage extends StatefulWidget {
  final CalendarService? service;
  final DateTime? initialDate;

  const PlannerPage({
    super.key,
    this.service,
    this.initialDate,
  });

  @override
  State<PlannerPage> createState() => _PlannerPageState();
}

class _PlannerPageState extends State<PlannerPage> {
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
    _service = widget.service ?? CalendarService();
  }

  Future<void> _openAddDialog() async {
    final saved = await showAddEventDialog(
      context: context,
      selectedDay: _selectedDay,
      service: _service,
    );
    if (saved) setState(() {});
  }

  void _selectDay(DateTime day) {
    setState(() => _selectedDay = DateTime(day.year, day.month, day.day));
  }

  void _toggleEvent(CalendarEvent event) {
    setState(() => _service.toggleDone(event.id));
  }

  @override
  Widget build(BuildContext context) {
    final week = _service.weekDays(_selectedDay);
    final monthName = _months[_selectedDay.month - 1];

    return Scaffold(
      drawer: PlannerDrawer(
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
                  color: Theme.of(context).colorScheme.primary,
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
        onPressed: _openAddDialog,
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
                onTapEvent: _toggleEvent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
