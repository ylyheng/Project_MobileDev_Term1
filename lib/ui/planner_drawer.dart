import 'package:flutter/material.dart';

class PlannerDrawer extends StatelessWidget {
  final String studentName;
  final String selectedFilter;
  final ValueChanged<String> onSelectFilter;

  const PlannerDrawer({
    super.key,
    required this.studentName,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  Widget _buildItem(
    BuildContext context, {
    required String value,
    required String label,
    required IconData icon,
  }) {
    final isSelected = selectedFilter == value;
    final color = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: ListTile(
        dense: true,
        leading: Icon(icon, size: 20, color: isSelected ? color : const Color(0xFF6B7280)),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? color : const Color(0xFF2C3A47),
          ),
        ),
        selected: isSelected,
        selectedTileColor: color.withValues(alpha: 0.08),
        onTap: () {
          onSelectFilter(value);
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.auto_stories_outlined,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Velea',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F2933),
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$studentName · Study Planner',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 6),
              child: Text(
                'VIEW',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: Color(0xFF8A94A1),
                ),
              ),
            ),
            _buildItem(
              context,
              value: 'All',
              label: 'All Events',
              icon: Icons.calendar_view_week_outlined,
            ),
            _buildItem(
              context,
              value: 'Class',
              label: 'Classes',
              icon: Icons.school_outlined,
            ),
            _buildItem(
              context,
              value: 'Exam',
              label: 'Exams',
              icon: Icons.quiz_outlined,
            ),
            _buildItem(
              context,
              value: 'Assignment',
              label: 'Assignments',
              icon: Icons.assignment_outlined,
            ),
            _buildItem(
              context,
              value: 'Task',
              label: 'Tasks',
              icon: Icons.check_circle_outline,
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: Text(
                'Stay organized, one week at a time.',
                style: TextStyle(fontSize: 12, color: Color(0xFF9AA5B1)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
