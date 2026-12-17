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
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: isSelected,
      onTap: () {
        onSelectFilter(value);
        Navigator.of(context).pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Velea',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '$studentName • Study Planner',
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
          _buildItem(
            context,
            value: 'All',
            label: 'All Events',
            icon: Icons.calendar_view_week,
          ),
          _buildItem(
            context,
            value: 'Class',
            label: 'Classes',
            icon: Icons.school,
          ),
          _buildItem(
            context,
            value: 'Exam',
            label: 'Exams',
            icon: Icons.quiz,
          ),
          _buildItem(
            context,
            value: 'Assignment',
            label: 'Assignments',
            icon: Icons.assignment,
          ),
          _buildItem(
            context,
            value: 'Task',
            label: 'Tasks',
            icon: Icons.check_circle,
          ),
        ],
      ),
    );
  }
}
