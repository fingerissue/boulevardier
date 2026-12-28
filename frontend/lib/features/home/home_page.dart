import 'package:boulevardier/core/layout/site_layout.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      child: Text(
        "HOME",
        style: AppTypography.display,
      ),
    );
  }
}
