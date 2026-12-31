import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class AboutProfile extends StatelessWidget {
  const AboutProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "About Profile",
      style: AppTypography.heading,
    );
  }
}
