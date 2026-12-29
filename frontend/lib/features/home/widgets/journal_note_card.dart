import 'package:boulevardier/core/widgets/primary_button.dart';
import 'package:boulevardier/core/widgets/site_card.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class JournalNoteCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onPressed;

  const JournalNoteCard({
    required this.title,
    required this.description,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SiteCard(
      shadowColor: AppColors.red,
      backgroundColor: AppColors.ink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "JOURNAL / VELOG SERIES",
            style: AppTypography.eyebrow.copyWith(
              color: const Color(0xFFFF6B52),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            title,
            style: AppTypography.heading.copyWith(
              fontSize: 30,
              color: AppColors.background,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            description,
            style: AppTypography.cardDescription.copyWith(
              color: AppColors.background.withValues(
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
            inverted: true,
          ),
        ],
      ),
    );
  }
}
