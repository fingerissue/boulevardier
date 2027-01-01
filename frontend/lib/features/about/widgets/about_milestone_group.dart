import 'package:boulevardier/features/about/models/milestone_geometry.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneGroup extends StatelessWidget {
  final String title;
  final Color color;
  final List<Widget> children;
  final VoidCallback onTogglePressed;
  final bool isExpanded;
  final Key? dividerKey;

  const AboutMilestoneGroup({
    required this.title,
    required this.color,
    this.isExpanded = false,
    this.dividerKey,
    required this.children,
    required this.onTogglePressed,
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
          key: dividerKey,
          height: MilestoneLayoutGeometry.dividerThickness,
          thickness: MilestoneLayoutGeometry.dividerThickness,
          color: color,
        ),
        const SizedBox(
          height: 16,
        ),
        ...children,
        const SizedBox(
          height: 16,
        ),
        TextButton(
          onPressed: onTogglePressed,
          style: TextButton.styleFrom(
            foregroundColor: color,
            padding: const EdgeInsets.all(0),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isExpanded) ...const [
                Icon(
                  Icons.arrow_back,
                  size: 14,
                ),
                SizedBox(
                  width: 6,
                ),
              ],
              Text(
                isExpanded ? "Back to overview" : "View all",
                style: AppTypography.label,
              ),
              if (!isExpanded) ...const [
                SizedBox(
                  width: 6,
                ),
                Icon(
                  Icons.arrow_forward,
                  size: 14,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
