import 'package:boulevardier/features/about/widgets/about_record_fold.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AboutRecord extends StatelessWidget {
  const AboutRecord({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: BoxBorder.all(
              color: AppColors.ink,
              width: 2,
            ),
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "LESS SUBJECTIVE.",
                style: AppTypography.eyebrow,
              ),
              const SizedBox(
                height: 8,
              ),
              Text(
                "On record.",
                style: AppTypography.heading.copyWith(
                  fontSize: 40,
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              Text(
                "Education",
                style: AppTypography.heading.copyWith(
                  fontSize: 24,
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.ink,
              ),
              const SizedBox(
                height: 16,
              ),
              const AboutRecordItem(
                title: "title",
                description: "description",
                period: "period",
              ),
              const SizedBox(
                height: 16,
              ),
              const AboutRecordItem(
                title: "title",
                period: "period",
              ),
              const SizedBox(
                height: 32,
              ),
              Text(
                "Experience",
                style: AppTypography.heading.copyWith(
                  fontSize: 24,
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.ink,
              ),
              const SizedBox(
                height: 16,
              ),
              const AboutRecordItem(
                title: "title",
                period: "period",
              ),
            ],
          ),
        ),
        const Positioned(
          left: 1,
          top: 1,
          child: AboutRecordFold(),
        ),
      ],
    );
  }
}
