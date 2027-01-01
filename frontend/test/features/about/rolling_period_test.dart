import 'package:boulevardier/features/about/widgets/rolling_period.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'completed period stays hidden after resize and resets on remount',
    (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(
        1280,
        800,
      );
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const period = RollingPeriod(
        style: TextStyle(
          fontSize: 112,
        ),
      );
      Widget page(Widget child) => Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: child,
        ),
      );

      await tester.pumpWidget(page(period));
      final finder = find.byType(RollingPeriod);
      final opacity = find.descendant(
        of: finder,
        matching: find.byType(Opacity),
      );
      double alpha() => tester.widget<Opacity>(opacity).opacity;
      final initialSize = tester.getSize(finder);
      expect(
        alpha(),
        1,
      );

      final mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
      );
      await mouse.addPointer(
        location: Offset.zero,
      );
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(finder));
      await tester.pump();
      await tester.pump(
        const Duration(
          milliseconds: 1300,
        ),
      );
      expect(
        alpha(),
        1,
      );
      final moving =
          tester
                  .widget<AnimatedBuilder>(
                    find.descendant(
                      of: finder,
                      matching: find.byType(AnimatedBuilder),
                    ),
                  )
                  .animation
              as Animation<double>;
      expect(
        moving.value,
        greaterThan(0),
      );
      expect(
        moving.value,
        lessThan(1),
      );
      await tester.pump(
        const Duration(
          milliseconds: 1300,
        ),
      );
      // The controller reports completion on a frame after its duration.
      await tester.pumpAndSettle();
      expect(
        alpha(),
        0,
      );
      expect(
        tester.getSize(finder),
        initialSize,
      );

      await mouse.moveTo(Offset.zero);
      tester.view.physicalSize = const Size(
        1920,
        800,
      );
      await tester.pumpAndSettle();
      expect(
        alpha(),
        0,
      );
      expect(
        tester.getSize(finder),
        initialSize,
      );
      await mouse.moveTo(tester.getCenter(finder));
      await tester.pumpAndSettle();
      expect(
        alpha(),
        0,
      );

      await mouse.moveTo(Offset.zero);
      await tester.pumpWidget(page(const Text('HOME')));
      expect(
        finder,
        findsNothing,
      );
      await tester.pumpWidget(page(period));
      expect(
        alpha(),
        1,
      );
      expect(
        tester.getSize(finder),
        initialSize,
      );
      expect(
        tester.takeException(),
        isNull,
      );
    },
  );
}
