import 'package:flutter/material.dart';
import '../model/calendar_event.dart';
import '../service/calendar_service.dart';
import '../ui/day_events_sheet.dart';
import '../ui/drawer/planner_drawer.dart';
import '../ui/month_grid.dart';
import 'add_event_screen.dart';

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

  Future<void> _openAddScreen([DateTime? day]) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AddEventScreen(
          selectedDay: day ?? _selectedDay,
          service: _service,
        ),
      ),
    );
    if (saved == true) setState(() {});
  }

  Future<void> _openDayEvents(CalendarEvent event) async {
    final addEvent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DayEventsSheet(
        day: event.date,
        events: _service.eventsForDay(event.date),
        onToggleEvent: _toggleEvent,
      ),
    );

    if (addEvent == true && mounted) await _openAddScreen(event.date);
  }

  void _selectDay(DateTime day) {
    setState(() => _selectedDay = DateTime(day.year, day.month, day.day));
  }

  void _toggleEvent(CalendarEvent event) {
    setState(() => _service.toggleDone(event.id));
  }

  @override
  Widget build(BuildContext context) {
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
            tooltip: 'Previous month',
            icon: const Icon(Icons.chevron_left),
            onPressed: () => setState(() {
              _selectedDay = DateTime(
                _selectedDay.year,
                _selectedDay.month - 1,
                1,
              );
            }),
          ),
          IconButton(
            tooltip: 'Next month',
            icon: const Icon(Icons.chevron_right),
            onPressed: () => setState(() {
              _selectedDay = DateTime(
                _selectedDay.year,
                _selectedDay.month + 1,
                1,
              );
            }),
          ),
          const SizedBox(width: 4),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        tooltip: 'Add task or exam',
        child: const Icon(Icons.add),
      ),
      body: MonthGrid(
        selectedDay: _selectedDay,
        typeFilter: _typeFilter,
        service: _service,
        onSelectDay: _selectDay,
        onTapEvent: _openDayEvents,
      ),
    );
  }
}
