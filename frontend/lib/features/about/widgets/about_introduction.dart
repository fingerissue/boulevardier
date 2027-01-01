import 'dart:math' as math;

import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AboutIntroduction extends StatelessWidget {
  const AboutIntroduction({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.green,
        border: BoxBorder.all(
          color: AppColors.ink,
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.ink,
            offset: Offset(
              6,
              6,
            ),
          ),
        ],
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "AN UNSOLICITED PORTRAIT*",
                style: AppTypography.eyebrow.copyWith(
                  color: AppColors.yellow,
                ),
              ),
              Transform.rotate(
                angle: -math.pi / 180 * 7,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  color: AppColors.yellow,
                  child: Text(
                    "*대필.",
                    style: AppTypography.eyebrow.copyWith(
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 24,
          ),
          Text(
            "A person\nbehind the work.",
            style: AppTypography.display.copyWith(
              fontSize: 56,
              color: AppColors.background,
              height: 1.05,
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Container(
            width: 300,
            height: 4,
            color: AppColors.yellow,
          ),
          const SizedBox(
            height: 24,
          ),
          Text(
            "어쩌고저쩌고",
            style: AppTypography.body.copyWith(
              color: AppColors.background,
              height: 1.7,
            ),
          ),
          const SizedBox(
            height: 32,
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.background.withValues(
              alpha: 0.5,
            ),
          ),
          const SizedBox(
            height: 16,
          ),
          Text(
            "Written by _______",
            style: AppTypography.label.copyWith(
              color: AppColors.background,
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            "추가적인 문구",
            style: AppTypography.label.copyWith(
              fontSize: 12,
              color: AppColors.background.withValues(
                alpha: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
