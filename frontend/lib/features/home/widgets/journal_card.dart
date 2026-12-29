import 'package:boulevardier/core/widgets/primary_button.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class JournalCard extends StatelessWidget {
  final Widget image;
  final String title;
  final String description;
  final VoidCallback onPressed;

  const JournalCard({
    required this.image,
    required this.title,
    required this.description,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: BoxBorder.all(
          color: AppColors.ink,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: AppColors.red, offset: Offset(6, 6)),
        ],
      ),
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: AspectRatio(
              aspectRatio: 16.0 / 9.0,
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                foregroundDecoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.ink,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: image,
              ),
            ),
          ),
          const SizedBox(
            width: 32,
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "JOURNAL / VELOG SERIES",
                  style: AppTypography.label.copyWith(
                    fontSize: 11,
                    color: AppColors.red,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  title,
                  style: AppTypography.heading,
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  description,
                  style: AppTypography.body.copyWith(
                    fontSize: 14,
                    height: 1.5,
                    color: AppColors.ink.withValues(
                      alpha: 0.8,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                PrimaryButton(
                  label: "Read on Velog",
                  icon: Icons.arrow_outward,
                  onPressed: onPressed,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
