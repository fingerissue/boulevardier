import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class AboutIntroduction extends StatelessWidget {
  const AboutIntroduction({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "About Introduction",
      style: AppTypography.heading,
    );
  }
}
