import 'package:boulevardier/features/about/about_page.dart';
import 'package:boulevardier/features/home/home_page.dart';
import 'package:boulevardier/features/journal/journal_page.dart';
import 'package:boulevardier/features/works/works_page.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      pageBuilder: (BuildContext context, GoRouterState state) {
        return NoTransitionPage(
          child: const HomePage(),
          key: state.pageKey,
        );
      },
    ),
    GoRoute(
      path: '/about',
      pageBuilder: (BuildContext context, GoRouterState state) {
        return NoTransitionPage(
          child: const AboutPage(),
          key: state.pageKey,
        );
      },
    ),
    GoRoute(
      path: '/works',
      pageBuilder: (BuildContext context, GoRouterState state) {
        return NoTransitionPage(
          child: const WorksPage(),
          key: state.pageKey,
        );
      },
    ),
    GoRoute(
      path: '/journal',
      pageBuilder: (BuildContext context, GoRouterState state) {
        return NoTransitionPage(
          child: const JournalPage(),
          key: state.pageKey,
        );
      },
    ),
  ],
);
