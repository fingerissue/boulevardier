import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneOverview extends StatelessWidget {
  final ValueChanged<MilestoneCategory> onCategorySelected;

  const AboutMilestoneOverview({
    required this.onCategorySelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildOverviewGroup(
          MilestoneCategory.certifications,
          3,
          const [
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
        const SizedBox(
          width: 32,
        ),
        _buildOverviewGroup(
          MilestoneCategory.honorsAndAwards,
          5,
          const [
            AboutRecordItem(
              title: "title",
              period: "period",
            ),
          ],
        ),
        const SizedBox(
          width: 32,
        ),
        _buildOverviewGroup(
          MilestoneCategory.pressAndMedia,
          4,
          const [
            AboutRecordItem(
              title: "title",
              period: "period",
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOverviewGroup(
    MilestoneCategory category,
    int flex,
    List<Widget> children,
  ) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: EdgeInsets.only(
          top: category.topOffset,
        ),
        child: AboutMilestoneGroup(
          title: category.label,
          color: category.color,
          children: children,
          onTogglePressed: () => onCategorySelected(category),
        ),
      ),
    );
  }
}
