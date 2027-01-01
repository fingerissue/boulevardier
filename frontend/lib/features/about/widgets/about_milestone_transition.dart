import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:boulevardier/features/about/models/milestone_category.dart';
import 'package:boulevardier/features/about/models/milestone_geometry.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneTransition extends StatelessWidget {
  static const _fadeMilliseconds = 100;
  static const _movementMilliseconds = 650;
  static const duration = Duration(
    milliseconds: _movementMilliseconds + 2 * _fadeMilliseconds,
  );

  final MilestoneGeometry from;
  final MilestoneGeometry to;
  final double progress;
  final Widget outgoing;
  final Widget incoming;

  const AboutMilestoneTransition({
    required this.from,
    required this.to,
    required this.progress,
    required this.outgoing,
    required this.incoming,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final elapsed = progress * duration.inMilliseconds;
    final movementEnd = _fadeMilliseconds + _movementMilliseconds;
    final movement = Curves.easeInOut.transform(
      ((elapsed - _fadeMilliseconds) / _movementMilliseconds)
          .clamp(
            0.0,
            1.0,
          )
          .toDouble(),
    );
    final fadingOut = elapsed < _fadeMilliseconds;
    final fadingIn = elapsed > movementEnd;

    // Content is only visible at its own measured geometry. During the
    // movement, just the colored rules and the section height interpolate.
    return SizedBox(
      height: ui.lerpDouble(
        from.height,
        to.height,
        movement,
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _MilestoneLinePainter(
                from: from.lines,
                to: to.lines,
                progress: movement,
              ),
            ),
          ),
          if (fadingOut || fadingIn)
            Positioned(
              left: 0,
              top: 0,
              right: 0,
              child: Opacity(
                opacity:
                    (fadingOut
                            ? 1 - elapsed / _fadeMilliseconds
                            : (elapsed - movementEnd) / _fadeMilliseconds)
                        .clamp(
                          0.0,
                          1.0,
                        )
                        .toDouble(),
                child: fadingOut ? outgoing : incoming,
              ),
            ),
        ],
      ),
    );
  }
}

class _MilestoneLinePainter extends CustomPainter {
  final Map<MilestoneCategory, Rect> from;
  final Map<MilestoneCategory, Rect> to;
  final double progress;

  const _MilestoneLinePainter({
    required this.from,
    required this.to,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.clipRect(Offset.zero & size);

    for (final category in MilestoneCategory.values) {
      final start = from[category]!;
      final end = to[category]!;
      final startVertical = start.height > start.width;
      final endVertical = end.height > end.width;
      final center = Offset.lerp(
        start.center,
        end.center,
        progress,
      )!;
      final length = ui.lerpDouble(
        startVertical ? start.height : start.width,
        endVertical ? end.height : end.width,
        progress,
      )!;
      final thickness = ui.lerpDouble(
        startVertical ? start.width : start.height,
        endVertical ? end.width : end.height,
        progress,
      )!;
      final angle = ui.lerpDouble(
        startVertical ? math.pi / 2 : 0,
        endVertical ? math.pi / 2 : 0,
        progress,
      )!;
      final radius =
          Offset(
            math.cos(angle),
            math.sin(angle),
          ) *
          (length / 2);

      canvas.drawLine(
        center - radius,
        center + radius,
        Paint()
          ..color = category.color
          ..strokeWidth = thickness,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MilestoneLinePainter oldDelegate) {
    return oldDelegate.from != from ||
        oldDelegate.to != to ||
        oldDelegate.progress != progress;
  }
}
