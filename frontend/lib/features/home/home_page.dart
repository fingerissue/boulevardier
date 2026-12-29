import 'package:boulevardier/core/layout/site_layout.dart';
import 'package:boulevardier/features/home/sections/home_collection.dart';
import 'package:boulevardier/features/home/sections/home_hero.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.sectionVertical,
        ),
        child: Column(
          children: [
            HomeHero(),
            SizedBox(
              height: AppSpacing.sectionGap,
            ),
            HomeCollection(),
          ],
        ),
      ),
    );
  }
}
