import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class AboutRecordItem extends StatelessWidget {
  final String title;
  final String? description;
  final String period;

  const AboutRecordItem({
    required this.title,
    required this.period,
    this.description,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.body.copyWith(
            fontWeight: FontWeight(600),
          ),
        ),
        if (description != null) ...[
          const SizedBox(
            height: 4,
          ),
          Text(
            description!,
            style: AppTypography.body.copyWith(
              fontSize: 14,
            ),
          ),
        ],
        const SizedBox(
          height: 4,
        ),
        Text(
          period,
          style: AppTypography.body.copyWith(
            fontSize: 12,
            color: AppColors.ink.withValues(
              alpha: 0.6,
            ),
          ),
        ),
      ],
    );
  }
}
