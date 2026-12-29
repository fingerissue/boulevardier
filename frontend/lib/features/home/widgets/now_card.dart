import 'dart:math';

import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

enum NowCategory {
  project("PROJECT"),
  study("STUDY"),
  certification("CERTIFICATION"),
  interest("INTEREST");

  final String label;

  const NowCategory(this.label);
}

class NowCard extends StatelessWidget {
  final String title;
  final String description;
  final NowCategory category;

  const NowCard({
    required this.category,
    required this.title,
    required this.description,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: pi / 180,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.yellow,
          border: Border.all(
            color: AppColors.ink,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: AppColors.ink,
              offset: Offset(5, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "NOW / ${category.label}",
              style: AppTypography.label.copyWith(
                fontSize: 11,
                letterSpacing: 1.2,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              title,
              style: AppTypography.heading.copyWith(
                fontSize: 24,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              description,
              style: AppTypography.body.copyWith(
                fontSize: 14,
                height: 1.5,
                color: AppColors.ink.withValues(
                  alpha: 0.85,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
