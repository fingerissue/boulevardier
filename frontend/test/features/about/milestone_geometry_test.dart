import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/models/milestone_geometry.dart';
import 'package:flutter_test/flutter_test.dart';

const _categories = MilestoneCategory.values;
const _layout = MilestoneLayoutGeometry(1200);

void main() {
  test(
    'overview preserves the 3:5:4 widths and 32px gaps',
    () {
      final geometry = _layout.calculate(
        null,
        (category, expanded) =>
            (height: 200.0 + category.index * 10, dividerTop: 40.0),
      )!;

      final blue = geometry.lines[_categories[0]]!;
      final red = geometry.lines[_categories[1]]!;
      final green = geometry.lines[_categories[2]]!;
      expect(
        blue.width,
        closeTo(
          284,
          1e-8,
        ),
      );
      expect(
        red.width,
        closeTo(
          473.3333333333,
          1e-8,
        ),
      );
      expect(
        green.width,
        closeTo(
          378.6666666667,
          1e-8,
        ),
      );
      expect(
        red.left - blue.right,
        closeTo(
          32,
          1e-8,
        ),
      );
      expect(
        green.left - red.right,
        closeTo(
          32,
          1e-8,
        ),
      );
      expect(
        green.right,
        closeTo(
          1200,
          1e-8,
        ),
      );
      expect(
        blue.top,
        40,
      );
      expect(
        red.top,
        64,
      );
      expect(
        green.top,
        88,
      );
      expect(
        geometry.height,
        268,
      );
    },
  );

  for (final selected in _categories) {
    test(
      '${selected.label}: expanded geometry measures only the selected mode',
      () {
        final measured = <(MilestoneCategory, bool)>[];
        final geometry = _layout.calculate(
          selected,
          (category, expanded) {
            measured.add((category, expanded));
            return (height: expanded ? 380.0 : 200.0, dividerTop: 60.0);
          },
        )!;
        expect(
          measured,
          [(selected, true)],
        );
        expect(
          geometry.height,
          380,
        );
        expect(
          geometry.lines[selected]!.left,
          44,
        );
        expect(
          geometry.lines[selected]!.right,
          1156,
        );
        expect(
          geometry.lines[selected]!.top,
          60,
        );
        expect(
          geometry.lines[selected]!.height,
          2,
        );

        final rails = _layout.railRects(
          selected,
          geometry.height,
        );
        final remaining = _categories
            .where((item) => item != selected)
            .toList();
        final weights = remaining.map((item) => 44 + item.topOffset).toList();
        for (var i = 0; i < remaining.length; i++) {
          final category = remaining[i];
          final rail = rails[category]!;
          final line = geometry.lines[category]!;
          expect(
            rail.left,
            category.index < selected.index ? 0 : 1156,
          );
          expect(
            rail.width,
            44,
          );
          expect(
            rail.height,
            closeTo(
              380 * weights[i] / (weights[0] + weights[1]),
              1e-8,
            ),
          );
          expect(
            line.width,
            4,
          );
          expect(
            line.center.dx,
            rail.center.dx,
          );
          expect(
            line.top,
            rail.top,
          );
          expect(
            line.height,
            rail.height,
          );
        }
        expect(
          rails[remaining.first]!.top,
          0,
        );
        expect(
          rails[remaining.first]!.bottom,
          closeTo(
            rails[remaining.last]!.top,
            1e-8,
          ),
        );
        expect(
          rails[remaining.last]!.bottom,
          closeTo(
            380,
            1e-8,
          ),
        );
      },
    );
  }

  test(
    'no geometry is emitted for an unavailable measurement',
    () {
      expect(
        _layout.calculate(
          null,
          (_, _) => null,
        ),
        isNull,
      );
      expect(
        _layout.calculate(
          _categories.first,
          (_, _) => null,
        ),
        isNull,
      );
    },
  );

  test(
    'new width and wrapping metrics update geometry independently',
    () {
      const narrow = MilestoneLayoutGeometry(720);
      final overview = narrow.calculate(
        null,
        (category, expanded) => (
          height: category == _categories.first ? 300.0 : 200.0,
          dividerTop: category == _categories.first ? 80.0 : 40.0,
        ),
      )!;
      expect(
        overview.height,
        300,
      );
      expect(
        overview.lines[_categories.first]!.width,
        164,
      );
      expect(
        overview.lines[_categories.first]!.top,
        80,
      );
      expect(
        overview.lines[_categories.last]!.right,
        closeTo(
          720,
          1e-8,
        ),
      );
      expect(
        narrow.expandedWidth,
        632,
      );
    },
  );
}
