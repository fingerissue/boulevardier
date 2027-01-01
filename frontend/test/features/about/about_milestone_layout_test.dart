import 'dart:ui' as ui;

import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_group.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_layout.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_rail.dart';
import 'package:boulevardier/features/about/widgets/about_milestone_transition.dart';
import 'package:boulevardier/features/about/widgets/about_record_item.dart';
import 'package:boulevardier/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _categories = MilestoneCategory.values;
const _footerKey = ValueKey('test-footer');

Finder _group(MilestoneCategory category) => find.byWidgetPredicate(
  (widget) => widget is AboutMilestoneGroup && widget.title == category.label,
);

Finder _rail(MilestoneCategory category) => find.byWidgetPredicate(
  (widget) => widget is AboutMilestoneRail && widget.label == category.label,
);

Finder _viewAll(MilestoneCategory category) => find.descendant(
  of: _group(category),
  matching: find.text('View all'),
);

Finder get _layout => find.byType(AboutMilestoneLayout);
Finder get _transition => find.byType(AboutMilestoneTransition);

class _Harness {
  final List<MilestoneCategory> events = [];
  final ValueNotifier<MilestoneCategory?> selected = ValueNotifier(null);

  Future<void> mount(WidgetTester tester, {double width = 1200}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(
      width,
      1000,
    );
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(selected.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: SingleChildScrollView(
            child: ValueListenableBuilder<MilestoneCategory?>(
              valueListenable: selected,
              builder: (context, category, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AboutMilestoneLayout(
                      selectedCategory: category,
                      onCategorySelected: (value) {
                        events.add(value);
                        selected.value = category == value ? null : value;
                      },
                    ),
                    const SizedBox(
                      key: _footerKey,
                      height: 1,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester.takeException(),
      isNull,
    );
  }
}

void _expectOverview(WidgetTester tester) {
  expect(
    find.byType(AboutMilestoneGroup),
    findsNWidgets(3),
  );
  expect(
    find.text('View all'),
    findsNWidgets(3),
  );
  expect(
    find.byType(AboutRecordItem),
    findsNWidgets(6),
  );
  expect(
    find.byType(AboutMilestoneRail),
    findsNothing,
  );
  expect(
    _transition,
    findsNothing,
  );
  expect(
    tester.takeException(),
    isNull,
  );
}

void _expectExpanded(WidgetTester tester, MilestoneCategory selected) {
  expect(
    find.byType(AboutMilestoneGroup),
    findsOneWidget,
  );
  expect(
    _group(selected),
    findsOneWidget,
  );
  expect(
    find.text('Back to overview'),
    findsOneWidget,
  );
  expect(
    find.byType(AboutRecordItem),
    findsNWidgets(6),
  );
  expect(
    find.byType(AboutMilestoneRail),
    findsNWidgets(2),
  );
  expect(
    _transition,
    findsNothing,
  );

  final bounds = tester.getRect(_layout);
  final group = tester.getRect(_group(selected));
  expect(
    group.left - bounds.left,
    closeTo(
      44,
      0.01,
    ),
  );
  expect(
    bounds.right - group.right,
    closeTo(
      44,
      0.01,
    ),
  );
  expect(
    group.height,
    closeTo(
      bounds.height,
      0.01,
    ),
  );

  final remaining = _categories.where((item) => item != selected).toList();
  final totalWeight = remaining.fold<double>(
    0,
    (sum, category) => sum + 44 + category.topOffset,
  );

  for (final category in remaining) {
    final rail = _rail(category);
    final rect = tester.getRect(rail);
    expect(
      rect.width,
      closeTo(
        44,
        0.01,
      ),
    );
    expect(
      rect.height,
      closeTo(
        bounds.height * (44 + category.topOffset) / totalWeight,
        0.01,
      ),
    );
    expect(
      category.index < selected.index ? rect.left : rect.right,
      closeTo(
        category.index < selected.index ? bounds.left : bounds.right,
        0.01,
      ),
    );
    expect(
      category == remaining.first ? rect.top : rect.bottom,
      closeTo(
        category == remaining.first ? bounds.top : bounds.bottom,
        0.01,
      ),
    );

    final line = find.descendant(
      of: rail,
      matching: find.byWidgetPredicate(
        (widget) => widget is ColoredBox && widget.color == category.color,
      ),
    );
    expect(
      line,
      findsOneWidget,
    );
    expect(
      tester.getSize(line).width,
      closeTo(
        4,
        0.01,
      ),
    );
    expect(
      tester.getSize(line).height,
      closeTo(
        rect.height,
        0.01,
      ),
    );

    final button = find.descendant(
      of: rail,
      matching: find.byType(TextButton),
    );
    expect(
      tester.getSize(button).width,
      closeTo(
        44,
        0.01,
      ),
    );
    final tooltip = find.descendant(
      of: rail,
      matching: find.byType(Tooltip),
    );
    expect(
      tester.widget<Tooltip>(tooltip).message,
      category.label,
    );
  }
  expect(
    tester.takeException(),
    isNull,
  );
}

Future<void> _start(WidgetTester tester, Finder button) async {
  await tester.tap(button);
  await tester.pump();
  // The selection is laid out and measured in a post-frame callback.
  await tester.pump();
  expect(
    _transition,
    findsOneWidget,
  );
  expect(
    tester.takeException(),
    isNull,
  );
}

void _expectVisibleContentFits(WidgetTester tester) {
  final bounds = tester.getRect(_layout);
  for (final element in find.byType(AboutMilestoneGroup).evaluate()) {
    final finder = find.byWidget(element.widget);
    final rect = tester.getRect(finder);
    expect(
      rect.left,
      greaterThanOrEqualTo(bounds.left - 0.02),
    );
    expect(
      rect.top,
      greaterThanOrEqualTo(bounds.top - 0.02),
    );
    expect(
      rect.right,
      lessThanOrEqualTo(bounds.right + 0.02),
    );
    expect(
      rect.bottom,
      lessThanOrEqualTo(bounds.bottom + 0.02),
    );
    for (final record
        in find
            .descendant(
              of: finder,
              matching: find.byType(AboutRecordItem),
            )
            .evaluate()) {
      final box = record.renderObject! as RenderBox;
      final recordRect = box.localToGlobal(Offset.zero) & box.size;
      expect(
        recordRect.right,
        lessThanOrEqualTo(rect.right + 0.02),
      );
      expect(
        recordRect.bottom,
        lessThanOrEqualTo(rect.bottom + 0.02),
      );
    }
  }
  expect(
    tester.getRect(find.byKey(_footerKey)).top,
    closeTo(
      bounds.bottom,
      0.02,
    ),
  );
  expect(
    tester.takeException(),
    isNull,
  );
}

Future<void> _verifyTransitionFrames(WidgetTester tester) async {
  var sawOutgoing = false;
  var sawMovement = false;
  var sawIncoming = false;
  final start = tester.widget<AboutMilestoneTransition>(_transition);
  final from = start.from;
  final to = start.to;

  // Every 16ms, including phases where the old and new buttons still paint.
  for (var frame = 0; frame < 60; frame++) {
    if (_transition.evaluate().isEmpty) break;
    final widget = tester.widget<AboutMilestoneTransition>(_transition);
    expect(
      identical(
        widget.from,
        from,
      ),
      isTrue,
    );
    expect(
      identical(
        widget.to,
        to,
      ),
      isTrue,
    );
    final elapsed =
        widget.progress * AboutMilestoneTransition.duration.inMilliseconds;
    final movement = Curves.easeInOut.transform(
      ((elapsed - 100) / 650)
          .clamp(
            0.0,
            1.0,
          )
          .toDouble(),
    );
    expect(
      tester.getSize(_layout).height,
      closeTo(
        ui.lerpDouble(
          from.height,
          to.height,
          movement,
        )!,
        0.02,
      ),
    );
    if (elapsed < 100) {
      sawOutgoing = true;
      expect(
        find.byType(AboutMilestoneGroup),
        findsWidgets,
      );
    } else if (elapsed <= 750) {
      sawMovement = true;
      expect(
        find.byType(AboutMilestoneGroup),
        findsNothing,
      );
      expect(
        find.byType(AboutMilestoneRail),
        findsNothing,
      );
    } else if (elapsed < 850) {
      sawIncoming = true;
      expect(
        find.byType(AboutMilestoneGroup),
        findsWidgets,
      );
    }
    _expectVisibleContentFits(tester);
    await tester.pump(
      const Duration(
        milliseconds: 16,
      ),
    );
  }

  expect(
    sawOutgoing,
    isTrue,
  );
  expect(
    sawMovement,
    isTrue,
  );
  expect(
    sawIncoming,
    isTrue,
  );
  await tester.pumpAndSettle();
  expect(
    _transition,
    findsNothing,
  );
  expect(
    tester.getSize(_layout).height,
    closeTo(
      to.height,
      0.02,
    ),
  );
  _expectVisibleContentFits(tester);
}

void main() {
  for (final category in _categories) {
    testWidgets(
      'opens and returns from ${category.label}',
      (tester) async {
        final harness = _Harness();
        await harness.mount(tester);
        _expectOverview(tester);
        await _start(
          tester,
          _viewAll(category),
        );
        await _verifyTransitionFrames(tester);
        _expectExpanded(
          tester,
          category,
        );

        await _start(
          tester,
          find.text('Back to overview'),
        );
        await _verifyTransitionFrames(tester);
        _expectOverview(tester);
        expect(
          harness.events,
          [
            category,
            category,
          ],
        );
      },
    );
  }

  testWidgets(
    'switches directly between all categories using rails',
    (
      tester,
    ) async {
      final harness = _Harness();
      await harness.mount(tester);
      await _start(
        tester,
        _viewAll(_categories.first),
      );
      await tester.pumpAndSettle();
      _expectExpanded(
        tester,
        _categories.first,
      );

      for (final category in [
        _categories[1],
        _categories[2],
        _categories[0],
      ]) {
        await _start(
          tester,
          _rail(category),
        );
        await _verifyTransitionFrames(tester);
        _expectExpanded(
          tester,
          category,
        );
      }
      expect(
        harness.events,
        [
          _categories[0],
          _categories[1],
          _categories[2],
          _categories[0],
        ],
      );
    },
  );

  testWidgets(
    'rapid clicks cannot change the pending or animated selection',
    (
      tester,
    ) async {
      final harness = _Harness();
      await harness.mount(tester);
      final oldButton = tester.getCenter(_viewAll(_categories[1]));
      final firstButton = tester.getCenter(_viewAll(_categories[0]));

      await tester.tapAt(firstButton);
      // Two further taps arrive before any rebuild.
      await tester.tapAt(oldButton);
      await tester.tapAt(firstButton);
      await tester.pump();
      await tester.pump();
      expect(
        _transition,
        findsOneWidget,
      );
      await tester.pump(
        const Duration(
          milliseconds: 48,
        ),
      );
      await tester.tapAt(oldButton);
      await tester.pump(
        const Duration(
          milliseconds: 320,
        ),
      );
      await tester.tapAt(
        const Offset(
          1178,
          100,
        ),
      );
      await tester.pump(
        const Duration(
          milliseconds: 410,
        ),
      );
      final back = find.text('Back to overview');
      expect(
        back,
        findsOneWidget,
      );
      await tester.tapAt(tester.getCenter(back));
      await tester.pumpAndSettle();

      _expectExpanded(
        tester,
        _categories[0],
      );
      expect(
        harness.events,
        [_categories[0]],
      );
    },
  );

  testWidgets(
    'rail accepts edge clicks but not clicks outside 44px',
    (
      tester,
    ) async {
      final harness = _Harness();
      await harness.mount(tester);
      await _start(
        tester,
        _viewAll(_categories[0]),
      );
      await tester.pumpAndSettle();
      _expectExpanded(
        tester,
        _categories[0],
      );

      final rail = _rail(_categories[1]);
      final rect = tester.getRect(rail);
      await tester.tapAt(
        Offset(
          rect.left - 1,
          rect.center.dy,
        ),
      );
      await tester.tapAt(
        Offset(
          rect.right + 1,
          rect.center.dy,
        ),
      );
      await tester.pumpAndSettle();
      _expectExpanded(
        tester,
        _categories[0],
      );
      expect(
        harness.events,
        [_categories[0]],
      );

      // Not on the 4px colored line: still within the 44px button.
      await tester.tapAt(
        Offset(
          rect.left + 1,
          rect.center.dy,
        ),
      );
      await tester.pumpAndSettle();
      _expectExpanded(
        tester,
        _categories[1],
      );
      expect(
        harness.events,
        [
          _categories[0],
          _categories[1],
        ],
      );
    },
  );

  testWidgets(
    'resize during movement discards old width and remeasures',
    (
      tester,
    ) async {
      final harness = _Harness();
      await harness.mount(tester);
      final initialTitleHeight = tester
          .getSize(find.text(_categories[0].label))
          .height;

      await _start(
        tester,
        _viewAll(_categories[1]),
      );
      await tester.pump(
        const Duration(
          milliseconds: 320,
        ),
      );
      tester.view.physicalSize = const Size(
        720,
        1000,
      );
      await tester.pumpAndSettle();
      _expectExpanded(
        tester,
        _categories[1],
      );
      expect(
        tester.getSize(_group(_categories[1])).width,
        closeTo(
          632,
          0.01,
        ),
      );

      await _start(
        tester,
        find.text('Back to overview'),
      );
      await _verifyTransitionFrames(tester);
      _expectOverview(tester);
      expect(
        tester.getSize(_group(_categories[0])).width,
        closeTo(
          164,
          0.01,
        ),
      );
      expect(
        tester.getSize(find.text(_categories[0].label)).height,
        greaterThan(initialTitleHeight),
      );

      await _start(
        tester,
        _viewAll(_categories[0]),
      );
      await _verifyTransitionFrames(tester);
      _expectExpanded(
        tester,
        _categories[0],
      );
      tester.view.physicalSize = const Size(
        1200,
        1000,
      );
      await tester.pumpAndSettle();
      _expectExpanded(
        tester,
        _categories[0],
      );
      expect(
        tester.getSize(_group(_categories[0])).width,
        closeTo(
          1112,
          0.01,
        ),
      );
    },
  );
}
