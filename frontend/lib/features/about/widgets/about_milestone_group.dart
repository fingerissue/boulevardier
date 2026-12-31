import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneGroup extends StatelessWidget {
  final String title;
  final Color color;
  final List<Widget> children;

  const AboutMilestoneGroup({
    required this.title,
    required this.color,
    required this.children,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.heading.copyWith(
            fontSize: 24,
            color: color,
          ),
        ),
        const SizedBox(
          height: 12,
        ),
        Divider(
          height: 2,
          thickness: 2,
          color: color,
        ),
        const SizedBox(
          height: 16,
        ),
        ...children,
      ],
    );
  }
}
