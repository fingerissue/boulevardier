import 'package:boulevardier/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SiteFooterGraphic extends StatelessWidget {
  const SiteFooterGraphic({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(
      painter: _SiteFooterPainter(),
      size: Size(
        102,
        150,
      ),
    );
  }
}

class _SiteFooterPainter extends CustomPainter {
  const _SiteFooterPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(
      size.width / 102,
      size.height / 150,
    );

    final yellowPath = Path()
      ..moveTo(
        14,
        0,
      )
      ..lineTo(
        102,
        0,
      )
      ..lineTo(
        102,
        83,
      )
      ..lineTo(
        52,
        83,
      )
      ..close();

    final bluePath = Path()
      ..moveTo(
        52,
        83,
      )
      ..lineTo(
        102,
        83,
      )
      ..lineTo(
        102,
        150,
      )
      ..lineTo(
        0,
        150,
      )
      ..close();

    canvas.drawPath(
      yellowPath,
      Paint()..color = AppColors.yellow,
    );
    canvas.drawPath(
      bluePath,
      Paint()..color = AppColors.blue,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SiteFooterPainter oldDelegate) => false;
}
