import 'package:boulevardier/core/widgets/image_frame.dart';
import 'package:boulevardier/core/widgets/primary_button.dart';
import 'package:boulevardier/core/widgets/site_card.dart';
import 'package:boulevardier/theme/app_colors.dart';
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
    return SiteCard(
      shadowColor: AppColors.red,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: AspectRatio(
              aspectRatio: 16.0 / 9.0,
              child: ImageFrame(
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
                  style: AppTypography.eyebrow.copyWith(
                    color: AppColors.red,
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
                  style: AppTypography.cardDescription.copyWith(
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
