import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_rail.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_size_reporter.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_transition.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneLayout extends StatefulWidget {
  final MilestoneCategory? selectedCategory;
  final ValueChanged<MilestoneCategory> onCategorySelected;

  const AboutMilestoneLayout({
    required this.selectedCategory,
    required this.onCategorySelected,
    super.key,
  });

  @override
  State<AboutMilestoneLayout> createState() => _AboutMilestoneLayoutState();
}

class _AboutMilestoneLayoutState extends State<AboutMilestoneLayout> {
  MilestoneCategory? get selectedCategory => widget.selectedCategory;
  ValueChanged<MilestoneCategory> get onCategorySelected =>
      widget.onCategorySelected;

  final Map<MilestoneCategory, double> _groupHeights = {};

  double get _layoutHeight {
    final selected = selectedCategory;

    if (selected != null) {
      return _groupHeights[selected] ?? 360;
    }

    double height = 0;

    for (final category in MilestoneCategory.values) {
      final bottom = (_groupHeights[category] ?? 360) + category.topOffset;

      if (bottom > height) {
        height = bottom;
      }
    }

    return height;
  }

  double _groupHeight(MilestoneCategory category) {
    return _groupHeights[category] ?? 360;
  }

  void _updateGroupHeight(
    MilestoneCategory category,
    double height,
  ) {
    if (_groupHeights[category] == height) {
      return;
    }

    setState(() {
      _groupHeights[category] = height;
    });
  }

  Rect _calculateRect(
    MilestoneCategory category,
    double totalWidth,
  ) {
    final availableWidth = totalWidth - 64;
    final layoutHeight = _layoutHeight;
    final groupHeight = _groupHeight(category);

    if (selectedCategory != null) {
      if (category == selectedCategory) {
        return Rect.fromLTWH(
          44,
          0,
          totalWidth - 88,
          groupHeight,
        );
      }

      final isLeft = category.index < selectedCategory!.index;

      final remainingCategories = MilestoneCategory.values
          .where((item) => item != selectedCategory)
          .toList();

      final totalWeight = remainingCategories.fold<double>(
        0,
        (sum, item) => sum + 44 + item.topOffset,
      );

      final height = layoutHeight * (44 + category.topOffset) / totalWeight;

      final isTop = category == remainingCategories.first;

      return Rect.fromLTWH(
        isLeft ? 0 : totalWidth - 44,
        isTop ? 0 : layoutHeight - height,
        44,
        height,
      );
    }

    return switch (category) {
      MilestoneCategory.certifications => Rect.fromLTWH(
        0,
        0,
        availableWidth * 3 / 12,
        groupHeight,
      ),
      MilestoneCategory.honorsAndAwards => Rect.fromLTWH(
        availableWidth * 3 / 12 + 32,
        24,
        availableWidth * 5 / 12,
        groupHeight,
      ),
      MilestoneCategory.pressAndMedia => Rect.fromLTWH(
        availableWidth * 8 / 12 + 64,
        48,
        availableWidth * 4 / 12,
        groupHeight,
      ),
    };
  }

  Widget _buildExpandedContent() {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AboutRecordItem(title: "title", period: "period"),
              SizedBox(height: 16),
              AboutRecordItem(title: "title", period: "period"),
              SizedBox(height: 16),
              AboutRecordItem(title: "title", period: "period"),
            ],
          ),
        ),
        SizedBox(width: 32),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AboutRecordItem(title: "title", period: "period"),
              SizedBox(height: 16),
              AboutRecordItem(title: "title", period: "period"),
              SizedBox(height: 16),
              AboutRecordItem(title: "title", period: "period"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGroup(MilestoneCategory category) {
    final isExpanded = widget.selectedCategory == category;

    return AboutMilestoneGroup(
      title: category.label,
      color: category.color,
      isExpanded: isExpanded,
      onTogglePressed: () => widget.onCategorySelected(category),
      children: isExpanded
          ? [_buildExpandedContent()]
          : const [
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
              SizedBox(height: 16),
              AboutRecordItem(
                title: "title",
                period: "period",
              ),
            ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeInOut,
          height: _layoutHeight,
          child: Stack(
            children: [
              for (final category in MilestoneCategory.values)
                AnimatedPositioned.fromRect(
                  key: ValueKey(category),
                  rect: _calculateRect(
                    category,
                    constraints.maxWidth,
                  ),
                  duration: const Duration(milliseconds: 650),
                  curve: Curves.easeInOut,
                  child: AboutMilestoneTransition(
                    isCollapsed:
                        widget.selectedCategory != null &&
                        widget.selectedCategory != category,
                    contentWidth: _calculateRect(
                      category,
                      constraints.maxWidth,
                    ).width,
                    group: AboutMilestoneSizeReporter(
                      onHeightChanged: (height) =>
                          _updateGroupHeight(category, height),
                      child: _buildGroup(category),
                    ),
                    rail: AboutMilestoneRail(
                      label: category.label,
                      color: category.color,
                      onPressed: () => widget.onCategorySelected(category),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
