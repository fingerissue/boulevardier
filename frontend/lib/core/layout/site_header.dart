import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SiteHeader extends StatelessWidget {
  const SiteHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 4, 32, 4),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.ink, width: 2.0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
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
              SizedBox(
                width: 8,
              ),
              Text(
                "Fingerissue",
                style: AppTypography.heading.copyWith(fontSize: 24.0),
              ),
            ],
          ),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  context.go("/");
                },
                child: const Text(
                  "Home",
                  style: AppTypography.label,
                ),
              ),
              TextButton(
                onPressed: () {
                  context.go("/about");
                },
                child: const Text(
                  "About",
                  style: AppTypography.label,
                ),
              ),
              TextButton(
                onPressed: () {
                  context.go("/works");
                },
                child: const Text(
                  "Works",
                  style: AppTypography.label,
                ),
              ),
              TextButton(
                onPressed: () {
                  context.go("/journal");
                },
                child: const Text(
                  "Journal",
                  style: AppTypography.label,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
