import 'package:boulevardier/core/widgets/primary_button.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeHero extends StatelessWidget {
  const HomeHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  const TextSpan(
                    children: [
                      TextSpan(
                        text: "Beyond the code,\n",
                      ),
                      TextSpan(
                        text: "behind the creator.",
                        style: TextStyle(
                          color: AppColors.red,
                        ),
                      ),
                    ],
                  ),
                  style: AppTypography.display.copyWith(
                    height: 1.05,
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                const Text(
                  "이 부분과 위의 영어 부분,\n"
                  "모두 바꿔야 할 텍스트.",
                  style: AppTypography.body,
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryButton(
                  label: "About me",
                  icon: Icons.arrow_forward,
                  onPressed: () => context.go("/about"),
                ),
              ],
            ),
          ),
          const SizedBox(
            width: 32,
          ),
          const Expanded(
            flex: 2,
            child: Text(
              "Visual",
              style: AppTypography.display,
            ),
          ),
        ],
      ),
    );
  }
}
