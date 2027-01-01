import 'package:boulevardier/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AboutRecordFold extends StatelessWidget {
  const AboutRecordFold({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _AboutRecordFoldPainter(),
      size: const Size(
        32,
        32,
      ),
    );
  }
}

class _AboutRecordFoldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(
        0,
        0,
      )
      ..lineTo(
        size.width,
        0,
      )
      ..lineTo(
        0,
        size.height,
      )
      ..close();

    final fillPaint = Paint()..color = AppColors.yellow;

    final borderPaint = Paint()
      ..color = AppColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.bevel;

    canvas.drawPath(
      path,
      fillPaint,
    );
    canvas.drawPath(
      path,
      borderPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _AboutRecordFoldPainter oldDelegate) {
    return false;
  }
}
