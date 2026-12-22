import 'package:flutter/material.dart';
import '../model/calendar_event.dart';

class PlannerDrawer extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onSelectFilter;

  const PlannerDrawer({
    super.key,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  Widget _buildItem(BuildContext context, String value, String label) {
    final isSelected = selectedFilter == value;
    final theme = Theme.of(context);
    final prototype = value == 'All'
        ? null
        : CalendarEvent.create(
            id: '',
            title: '',
            type: value,
            date: DateTime.now(),
          );
    final icon = prototype?.icon ?? Icons.calendar_view_week_outlined;
    final color = isSelected
        ? theme.colorScheme.primary
        : (prototype?.color ?? theme.colorScheme.primary);

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label),
      selected: isSelected,
      selectedTileColor: theme.colorScheme.primary.withValues(alpha: 0.08),
      onTap: () {
        onSelectFilter(value);
        Navigator.of(context).pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 28, 24, 16),
              child: Text(
                'Velea',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2933),
                ),
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 8),
            _buildItem(context, 'All', 'All Events'),
            _buildItem(context, 'Class', 'Classes'),
            _buildItem(context, 'Exam', 'Exams'),
            _buildItem(context, 'Assignment', 'Assignments'),
            _buildItem(context, 'Event', 'Events'),
          ],
        ),
      ),
    );
  }
}
