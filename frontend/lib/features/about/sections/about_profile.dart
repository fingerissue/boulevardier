import 'package:boulevardier/features/about/widgets/about_profile_graphic.dart';
import 'package:boulevardier/features/about/widgets/rolling_period.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class AboutProfile extends StatelessWidget {
  const AboutProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final titleStyle = AppTypography.display.copyWith(
      fontSize: 112,
      letterSpacing: -3,
      color: AppColors.ink,
      height: 1.05,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "A PERSON IN PROGRESS.",
                  style: AppTypography.eyebrow,
                ),
                const SizedBox(
                  height: 8,
                ),
                Text.rich(
                  TextSpan(
                    text: "Fingerissue",
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: RollingPeriod(
                          style: titleStyle.copyWith(
                            color: AppColors.red,
                          ),
                        ),
                      ),
                    ],
                    style: titleStyle,
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Text(
                  "뭔가 적을 한 문장 정도..?",
                  style: AppTypography.body.copyWith(
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
          const Expanded(
            flex: 3,
            child: Center(
              child: AboutProfileGraphic(),
            ),
          ),
        ],
      ),
    );
  }
}
