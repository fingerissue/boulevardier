import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_rail.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

enum MilestoneCategory {
  certifications("Certifications", AppColors.blue, 0),
  honorsAndAwards("Honors & Awards", AppColors.red, 24),
  pressAndMedia("Press & Media", AppColors.green, 48);

  final String label;
  final Color color;
  final double topOffset;

  const MilestoneCategory(
    this.label,
    this.color,
    this.topOffset,
  );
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
          child: Padding(
            padding: EdgeInsets.only(
              top: MilestoneCategory.certifications.topOffset,
            ),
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
        ),
        const SizedBox(
          width: 32,
        ),
        Expanded(
          flex: 5,
          child: Padding(
            padding: EdgeInsets.only(
              top: MilestoneCategory.honorsAndAwards.topOffset,
            ),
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
            padding: EdgeInsets.only(
              top: MilestoneCategory.pressAndMedia.topOffset,
            ),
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
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 44),
          child: AboutMilestoneGroup(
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
          ),
        ),
        Positioned.fill(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: _buildRails(
                  selectedCategory,
                  constraints.maxHeight,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<Widget> _buildRails(
    MilestoneCategory selectedCategory,
    double height,
  ) {
    return switch (selectedCategory) {
      MilestoneCategory.certifications => [
        Positioned(
          left: 0,
          top: 0,
          height: _calculateRailHeight(
            MilestoneCategory.honorsAndAwards,
            selectedCategory,
            height,
          ),
          child: AboutMilestoneRail(
            label: MilestoneCategory.honorsAndAwards.label,
            color: MilestoneCategory.honorsAndAwards.color,
            onPressed: () => _selectCategory(MilestoneCategory.honorsAndAwards),
          ),
        ),
        Positioned(
          left: 0,
          bottom: 0,
          height: _calculateRailHeight(
            MilestoneCategory.pressAndMedia,
            selectedCategory,
            height,
          ),
          child: AboutMilestoneRail(
            label: MilestoneCategory.pressAndMedia.label,
            color: MilestoneCategory.pressAndMedia.color,
            onPressed: () => _selectCategory(MilestoneCategory.pressAndMedia),
          ),
        ),
      ],
      MilestoneCategory.honorsAndAwards => [
        Positioned(
          left: 0,
          top: 0,
          height: _calculateRailHeight(
            MilestoneCategory.certifications,
            selectedCategory,
            height,
          ),
          child: AboutMilestoneRail(
            label: MilestoneCategory.certifications.label,
            color: MilestoneCategory.certifications.color,
            onPressed: () => _selectCategory(MilestoneCategory.certifications),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          height: _calculateRailHeight(
            MilestoneCategory.pressAndMedia,
            selectedCategory,
            height,
          ),
          child: AboutMilestoneRail(
            label: MilestoneCategory.pressAndMedia.label,
            color: MilestoneCategory.pressAndMedia.color,
            onPressed: () => _selectCategory(MilestoneCategory.pressAndMedia),
          ),
        ),
      ],
      MilestoneCategory.pressAndMedia => [
        Positioned(
          right: 0,
          top: 0,
          height: _calculateRailHeight(
            MilestoneCategory.certifications,
            selectedCategory,
            height,
          ),
          child: AboutMilestoneRail(
            label: MilestoneCategory.certifications.label,
            color: MilestoneCategory.certifications.color,
            onPressed: () => _selectCategory(MilestoneCategory.certifications),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          height: _calculateRailHeight(
            MilestoneCategory.honorsAndAwards,
            selectedCategory,
            height,
          ),
          child: AboutMilestoneRail(
            label: MilestoneCategory.honorsAndAwards.label,
            color: MilestoneCategory.honorsAndAwards.color,
            onPressed: () => _selectCategory(MilestoneCategory.honorsAndAwards),
          ),
        ),
      ],
    };
  }

  double _calculateRailWeight(MilestoneCategory category) {
    return 44 + category.topOffset;
  }

  double _calculateRailHeight(
    MilestoneCategory category,
    MilestoneCategory selectedCategory,
    double height,
  ) {
    double totalWeight = 0;

    for (final item in MilestoneCategory.values) {
      if (item != selectedCategory) {
        totalWeight += _calculateRailWeight(item);
      }
    }

    return height * _calculateRailWeight(category) / totalWeight;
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
