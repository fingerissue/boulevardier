import 'dart:ui';

import 'package:boulevardier/features/about/models/milestone_category.dart';

typedef MilestoneGroupMetrics = ({double height, double dividerTop});

class MilestoneGeometry {
  final double height;
  final Map<MilestoneCategory, Rect> lines;

  MilestoneGeometry({
    required this.height,
    required Map<MilestoneCategory, Rect> lines,
  }) : lines = Map<MilestoneCategory, Rect>.unmodifiable(lines);
}

class MilestoneLayoutGeometry {
  static const double gap = 32;
  static const double railWidth = 44;
  static const double railLineWidth = 4;
  static const double dividerThickness = 2;
  // Preserves the original header + divider weight, including the top offset.
  static const double _headerWeight = 44;

  final double width;

  const MilestoneLayoutGeometry(this.width);

  double overviewWidth(MilestoneCategory category) {
    final availableWidth = width - 2 * gap;
    final flex = switch (category) {
      MilestoneCategory.certifications => 3,
      MilestoneCategory.honorsAndAwards => 5,
      MilestoneCategory.pressAndMedia => 4,
    };
    return availableWidth * flex / 12;
  }

  double get expandedWidth => width - 2 * railWidth;

  Map<MilestoneCategory, Rect> railRects(
    MilestoneCategory selected,
    double height,
  ) {
    final remaining = MilestoneCategory.values
        .where((category) => category != selected)
        .toList();
    final totalWeight = remaining.fold<double>(
      0,
      (sum, category) => sum + _headerWeight + category.topOffset,
    );
    final rects = <MilestoneCategory, Rect>{};

    for (final category in remaining) {
      final railHeight =
          height * (_headerWeight + category.topOffset) / totalWeight;
      rects[category] = Rect.fromLTWH(
        category.index < selected.index ? 0 : width - railWidth,
        category == remaining.first ? 0 : height - railHeight,
        railWidth,
        railHeight,
      );
    }

    return rects;
  }

  MilestoneGeometry? calculate(
    MilestoneCategory? selected,
    MilestoneGroupMetrics? Function(MilestoneCategory, bool) measureGroup,
  ) {
    final lines = <MilestoneCategory, Rect>{};
    double height = 0;

    if (selected == null) {
      double left = 0;
      for (final category in MilestoneCategory.values) {
        final metrics = measureGroup(
          category,
          false,
        );
        if (metrics == null) return null;

        final groupWidth = overviewWidth(category);
        lines[category] = Rect.fromLTWH(
          left,
          category.topOffset + metrics.dividerTop,
          groupWidth,
          dividerThickness,
        );
        final bottom = category.topOffset + metrics.height;
        if (bottom > height) height = bottom;
        left += groupWidth + gap;
      }
    } else {
      final metrics = measureGroup(
        selected,
        true,
      );
      if (metrics == null) return null;

      height = metrics.height;
      lines[selected] = Rect.fromLTWH(
        railWidth,
        metrics.dividerTop,
        expandedWidth,
        dividerThickness,
      );

      for (final entry in railRects(
        selected,
        height,
      ).entries) {
        final rail = entry.value;
        lines[entry.key] = Rect.fromLTWH(
          rail.center.dx - railLineWidth / 2,
          rail.top,
          railLineWidth,
          rail.height,
        );
      }
    }

    return MilestoneGeometry(
      height: height,
      lines: lines,
    );
  }
}
