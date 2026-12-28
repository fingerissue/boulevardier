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
      builder: (BuildContext context, GoRouterState state) {
        return const HomePage();
      },
    ),
    GoRoute(
      path: '/about',
      builder: (BuildContext context, GoRouterState state) {
        return const AboutPage();
      },
    ),
    GoRoute(
      path: '/works',
      builder: (BuildContext context, GoRouterState state) {
        return const WorksPage();
      },
    ),
    GoRoute(
      path: '/journal',
      builder: (BuildContext context, GoRouterState state) {
        return const JournalPage();
      },
    ),
  ],
);
