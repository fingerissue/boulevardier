import 'package:boulevardier/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ImageFrame extends StatelessWidget {
  final Widget child;

  const ImageFrame({
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      foregroundDecoration: BoxDecoration(
        border: Border.all(
          color: AppColors.ink,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
