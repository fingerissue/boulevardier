import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class WorksGallery extends StatelessWidget {
  const WorksGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Text(
        "Works Gallery",
        style: AppTypography.heading,
      ),
    );
  }
}
