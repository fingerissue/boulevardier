import 'package:boulevardier/core/layout/site_layout.dart';
import 'package:boulevardier/features/about/sections/about_milestones.dart';
import 'package:boulevardier/features/about/sections/about_portrait.dart';
import 'package:boulevardier/features/about/sections/about_profile.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:flutter/widgets.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.sectionVertical,
        ),
        child: Column(
          children: [
            AboutProfile(),
            SizedBox(
              height: AppSpacing.sectionGap,
            ),
            AboutPortrait(),
            SizedBox(
              height: AppSpacing.sectionGap,
            ),
            AboutMilestones(),
          ],
        ),
      ),
    );
  }
}
