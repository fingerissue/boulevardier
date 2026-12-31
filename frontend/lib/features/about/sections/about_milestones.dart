import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class AboutMilestones extends StatelessWidget {
  const AboutMilestones({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "About Milestones",
      style: AppTypography.heading,
    );
  }
}
