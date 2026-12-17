import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'model/student.dart';
import 'service/academic_data_service.dart';
import 'service/calendar_service.dart';
import 'ui/add_event_page.dart';
import 'ui/planner_page.dart';

void main() {
  runApp(const VeleaApp());
}

GoRouter createAppRouter({Student? initialStudent, DateTime? initialDate}) {
  final base = initialDate ?? DateTime.now();
  final startDay = DateTime(base.year, base.month, base.day);
  final student = initialStudent ??
      AcademicDataService().createSampleStudent(referenceDate: startDay);
  final service = CalendarService(student);

  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => PlannerPage(
          student: student,
          service: service,
          initialDate: startDay,
        ),
      ),
      GoRoute(
        path: '/add',
        builder: (context, state) {
          final selectedDay = (state.extra as DateTime?) ?? startDay;
          return AddEventPage(
            service: service,
            selectedDay: selectedDay,
            courses: student.courses,
          );
        },
      ),
    ],
  );
}

class VeleaApp extends StatefulWidget {
  final Student? initialStudent;
  final DateTime? initialDate;

  const VeleaApp({
    super.key,
    this.initialStudent,
    this.initialDate,
  });

  @override
  State<VeleaApp> createState() => _VeleaAppState();
}

class _VeleaAppState extends State<VeleaApp> {
  late final GoRouter _router = createAppRouter(
    initialStudent: widget.initialStudent,
    initialDate: widget.initialDate,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Velea - Study Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF121316),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1F24),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      routerConfig: _router,
    );
  }
}
