import 'package:flutter/material.dart';

class PlannerDrawer extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onSelectFilter;

  const PlannerDrawer({
    super.key,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  Widget _buildItem(
    BuildContext context,
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    final isSelected = selectedFilter == value;
    final theme = Theme.of(context);

    return ListTile(
      leading:
          Icon(icon, color: isSelected ? theme.colorScheme.primary : color),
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
            _buildItem(
              context,
              'All',
              'All',
              Icons.calendar_view_week_outlined,
              Theme.of(context).colorScheme.primary,
            ),
            _buildItem(
              context,
              'Exam',
              'Exams',
              Icons.quiz_outlined,
              const Color(0xFFD96C6C),
            ),
            _buildItem(
              context,
              'Task',
              'Tasks',
              Icons.check_circle_outline,
              const Color(0xFF7A7FC7),
            ),
          ],
        ),
      ),
    );
  }
}
