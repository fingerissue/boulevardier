import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class AboutRecord extends StatelessWidget {
  const AboutRecord({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "About Record",
      style: AppTypography.heading,
    );
    ;
  }
}
