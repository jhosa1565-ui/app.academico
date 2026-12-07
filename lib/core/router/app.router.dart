import 'package:go_router/go_router.dart';
import '../../pages/home.page.dart';
import '../../pages/students.detail.page.dart';
import '../../widgets/app.shell.widget.dart';
import 'package:app_academico/pages/students.page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AppShellWidget(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) {
            return const HomePage();
          },
        ),
        GoRoute(
          path: '/students',
          builder: (context, state) {
            return const StudentsPage();
          },
        ),
      ],
    ),
    GoRoute(
      path: '/student/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;

        return StudentDetailPage(id: id);
      },
    ),
  ],
);
