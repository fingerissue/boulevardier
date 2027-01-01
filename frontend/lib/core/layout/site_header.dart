import 'package:boulevardier/core/layout/site_nav_button.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SiteHeader extends StatelessWidget {
  const SiteHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageHorizontal,
        20,
        AppSpacing.pageHorizontal,
        0,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(
            color: AppColors.ink,
            width: 2.0,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
            ),
            child: InkWell(
              onTap: () => context.go("/"),
              child: Row(
                children: [
                  SizedBox(
                    width: 28,
                    height: 14,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.red.withAlpha(190),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 7,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.green.withAlpha(210),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 14,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.blue.withAlpha(230),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  const Text(
                    "Fingerissue",
                    style: AppTypography.wordmark,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 4,
              children: [
                SiteNavButton(
                  label: "Home",
                  path: "/",
                  backgroundColor: AppColors.background,
                  foregroundColor: AppColors.ink,
                ),
                SiteNavButton(
                  label: "About",
                  path: "/about",
                  backgroundColor: AppColors.green,
                  foregroundColor: AppColors.background,
                ),
                SiteNavButton(
                  label: "Works",
                  path: "/works",
                  backgroundColor: AppColors.blue,
                  foregroundColor: AppColors.background,
                ),
                SiteNavButton(
                  label: "Journal",
                  path: "/journal",
                  backgroundColor: AppColors.red,
                  foregroundColor: AppColors.background,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
