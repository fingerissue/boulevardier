import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestones extends StatelessWidget {
  const AboutMilestones({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.ink,
          ),
          SizedBox(
            height: 24,
          ),
          Text(
            "A few things along the way.",
            style: AppTypography.heading,
          ),
          SizedBox(
            height: 32,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: AboutMilestoneGroup(
                  title: "Certifications",
                  color: AppColors.blue,
                  children: [
                    AboutRecordItem(
                      title: "title",
                      period: "period",
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    AboutRecordItem(
                      title: "title",
                      period: "period",
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 32,
              ),
              Expanded(
                flex: 5,
                child: Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: AboutMilestoneGroup(
                    title: "Honors & Awards",
                    color: AppColors.red,
                    children: [
                      AboutRecordItem(
                        title: "title",
                        period: "period",
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 32,
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: EdgeInsets.only(top: 48),
                  child: AboutMilestoneGroup(
                    title: "Press & Media",
                    color: AppColors.green,
                    children: [
                      AboutRecordItem(
                        title: "title",
                        period: "period",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
