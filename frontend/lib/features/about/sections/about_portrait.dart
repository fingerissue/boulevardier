import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class AboutPortrait extends StatelessWidget {
  const AboutPortrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "About Portrait",
      style: AppTypography.heading,
    );
  }
}
