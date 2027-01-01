import 'dart:ui';

import 'package:boulevardier/theme/app_colors.dart';

enum MilestoneCategory {
  certifications(
    "Certifications",
    AppColors.blue,
    0,
  ),
  honorsAndAwards(
    "Honors & Awards",
    AppColors.red,
    24,
  ),
  pressAndMedia(
    "Press & Media",
    AppColors.green,
    48,
  );

  final String label;
  final Color color;
  final double topOffset;

  const MilestoneCategory(
    this.label,
    this.color,
    this.topOffset,
  );
}
