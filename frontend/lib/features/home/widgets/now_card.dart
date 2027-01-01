import 'dart:math';

import 'package:boulevardier/core/widgets/site_card.dart';
import 'package:boulevardier/theme/app_colors.dart';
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
      child: SiteCard(
        shadowColor: AppColors.ink,
        backgroundColor: AppColors.yellow,
        shadowOffset: const Offset(
          5,
          5,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "NOW / ${category.label}",
              style: AppTypography.eyebrow.copyWith(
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
              style: AppTypography.cardDescription.copyWith(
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
