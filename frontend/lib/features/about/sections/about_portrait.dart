import 'package:boulevardier/features/about/widgets/about_introduction.dart';
import 'package:boulevardier/features/about/widgets/about_record.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:flutter/widgets.dart';

class AboutPortrait extends StatelessWidget {
  const AboutPortrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: AboutIntroduction(),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.only(
                top: 40,
              ),
              child: AboutRecord(),
            ),
          ),
        ],
      ),
    );
  }
}
