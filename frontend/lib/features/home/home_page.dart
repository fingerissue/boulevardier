import 'package:boulevardier/core/layout/site_layout.dart';
import 'package:boulevardier/features/home/sections/home_hero.dart';
import 'package:boulevardier/features/home/sections/home_journal.dart';
import 'package:boulevardier/features/home/sections/home_works_now.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      child: Column(
        children: [
          HomeHero(),
          HomeWorksNow(),
          HomeJournal(),
        ],
      ),
    );
  }
}
