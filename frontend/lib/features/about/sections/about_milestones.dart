import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

enum MilestoneCategory {
  certifications("Certifications", AppColors.blue),
  honorsAndAwards("Honors & Awards", AppColors.red),
  pressAndMedia("Press & Media", AppColors.green);

  final String label;
  final Color color;

  const MilestoneCategory(this.label, this.color);
}

class AboutMilestones extends StatefulWidget {
  const AboutMilestones({super.key});

  @override
  State<AboutMilestones> createState() => _AboutMilestonesState();
}

class _AboutMilestonesState extends State<AboutMilestones> {
  MilestoneCategory? _selectedCategory;

  void _selectCategory(MilestoneCategory category) {
    setState(() {
      _selectedCategory = category == _selectedCategory ? null : category;
    });
  }

  Widget _buildOverview() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: AboutMilestoneGroup(
            title: MilestoneCategory.certifications.label,
            color: MilestoneCategory.certifications.color,
            children: const [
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
            onTogglePressed: () =>
                _selectCategory(MilestoneCategory.certifications),
          ),
        ),
        const SizedBox(
          width: 32,
        ),
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.only(top: 24),
            child: AboutMilestoneGroup(
              title: MilestoneCategory.honorsAndAwards.label,
              color: MilestoneCategory.honorsAndAwards.color,
              children: const [
                AboutRecordItem(
                  title: "title",
                  period: "period",
                ),
              ],
              onTogglePressed: () =>
                  _selectCategory(MilestoneCategory.honorsAndAwards),
            ),
          ),
        ),
        const SizedBox(
          width: 32,
        ),
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.only(top: 48),
            child: AboutMilestoneGroup(
              title: MilestoneCategory.pressAndMedia.label,
              color: MilestoneCategory.pressAndMedia.color,
              children: const [
                AboutRecordItem(
                  title: "title",
                  period: "period",
                ),
              ],
              onTogglePressed: () =>
                  _selectCategory(MilestoneCategory.pressAndMedia),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExpanded(MilestoneCategory selectedCategory) {
    return AboutMilestoneGroup(
      title: selectedCategory.label,
      color: selectedCategory.color,
      isExpanded: true,
      children: const [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
          ],
        ),
      ],
      onTogglePressed: () => _selectCategory(selectedCategory),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(
            height: 1,
            thickness: 1,
            color: AppColors.ink,
          ),
          const SizedBox(
            height: 24,
          ),
          const Text(
            "A few things along the way.",
            style: AppTypography.heading,
          ),
          const SizedBox(
            height: 32,
          ),
          _selectedCategory == null
              ? _buildOverview()
              : _buildExpanded(_selectedCategory!),
        ],
      ),
    );
  }
}
