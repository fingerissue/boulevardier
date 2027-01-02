import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class WorksIntro extends StatelessWidget {
  const WorksIntro({super.key});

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
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text.rich(
                TextSpan(
                  text: "Works",
                  children: const [
                    TextSpan(
                      text: ".",
                      style: TextStyle(
                        color: AppColors.blue,
                      ),
                    ),
                  ],
                  style: titleStyle,
                ),
              ),
              Text(
                "Things made along the way.",
                style: AppTypography.body.copyWith(
                  fontSize: 20,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 32,
          ),
          const Divider(
            height: 1,
            thickness: 1,
            color: AppColors.ink,
          ),
        ],
      ),
    );
  }
}
