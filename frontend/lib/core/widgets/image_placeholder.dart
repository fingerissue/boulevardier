import 'package:boulevardier/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ImagePlaceholder extends StatelessWidget {
  final double iconSize;

  const ImagePlaceholder({
    this.iconSize = 48,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: iconSize,
          color: AppColors.ink,
        ),
      ),
    );
  }
}
