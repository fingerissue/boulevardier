import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_expanded.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_overview.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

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
              ? AboutMilestoneOverview(
                  onCategorySelected: _selectCategory,
                )
              : AboutMilestoneExpanded(
                  selectedCategory: _selectedCategory!,
                  onCategorySelected: _selectCategory,
                ),
        ],
      ),
    );
  }
}
