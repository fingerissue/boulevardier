import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_rail.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneExpanded extends StatelessWidget {
  final MilestoneCategory selectedCategory;
  final ValueChanged<MilestoneCategory> onCategorySelected;

  const AboutMilestoneExpanded({
    required this.selectedCategory,
    required this.onCategorySelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
            onTogglePressed: () => onCategorySelected(selectedCategory),
          ),
        ),
        Positioned.fill(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: _buildRails(
                  constraints.maxHeight,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRail({
    required MilestoneCategory category,
    required double height,
    required bool isLeft,
    required bool isTop,
  }) {
    return Positioned(
      left: isLeft ? 0 : null,
      right: isLeft ? null : 0,
      top: isTop ? 0 : null,
      bottom: isTop ? null : 0,
      height: _calculateRailHeight(
        category,
        height,
      ),
      child: AboutMilestoneRail(
        label: category.label,
        color: category.color,
        onPressed: () => onCategorySelected(category),
      ),
    );
  }

  List<Widget> _buildRails(
    double height,
  ) {
    return switch (selectedCategory) {
      MilestoneCategory.certifications => [
        _buildRail(
          category: MilestoneCategory.honorsAndAwards,
          height: height,
          isLeft: false,
          isTop: true,
        ),
        _buildRail(
          category: MilestoneCategory.pressAndMedia,
          height: height,
          isLeft: false,
          isTop: false,
        ),
      ],
      MilestoneCategory.honorsAndAwards => [
        _buildRail(
          category: MilestoneCategory.certifications,
          height: height,
          isLeft: true,
          isTop: true,
        ),
        _buildRail(
          category: MilestoneCategory.pressAndMedia,
          height: height,
          isLeft: false,
          isTop: false,
        ),
      ],
      MilestoneCategory.pressAndMedia => [
        _buildRail(
          category: MilestoneCategory.certifications,
          height: height,
          isLeft: true,
          isTop: true,
        ),
        _buildRail(
          category: MilestoneCategory.honorsAndAwards,
          height: height,
          isLeft: true,
          isTop: false,
        ),
      ],
    };
  }

  double _calculateRailWeight(MilestoneCategory category) {
    return 44 + category.topOffset;
  }

  double _calculateRailHeight(
    MilestoneCategory category,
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
}
