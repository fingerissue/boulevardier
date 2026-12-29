import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeHero extends StatelessWidget {
  const HomeHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 40),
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
                      TextSpan(text: "Beyond the code,\n"),
                      TextSpan(
                        text: "behind the creator.",
                        style: TextStyle(color: AppColors.red),
                      ),
                    ],
                  ),
                  style: AppTypography.display.copyWith(height: 1.05),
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
                TextButton(
                  onPressed: () => context.go("/about"),
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.ink,
                    foregroundColor: AppColors.background,
                    textStyle: AppTypography.label,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 20,
                    ),
                    splashFactory: NoSplash.splashFactory,
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("About me"),
                      SizedBox(
                        width: 8,
                      ),
                      Icon(
                        Icons.arrow_forward,
                        size: 16,
                      ),
                    ],
                  ),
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
