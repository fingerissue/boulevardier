import 'package:boulevardier/core/layout/site_layout.dart';
import 'package:boulevardier/features/works/sections/works_gallery.dart';
import 'package:boulevardier/features/works/sections/works_intro.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:flutter/widgets.dart';

class WorksPage extends StatelessWidget {
  const WorksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.sectionVertical,
        ),
        child: Column(
          children: [
            WorksIntro(),
            SizedBox(
              height: AppSpacing.sectionGap,
            ),
            WorksGallery(),
          ],
        ),
      ),
    );
  }
}
