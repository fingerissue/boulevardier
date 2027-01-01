import 'package:boulevardier/features/about/models/milestone_geometry.dart';
import 'package:material_ui/material_ui.dart';

class AboutMilestoneRail extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const AboutMilestoneRail({
    required this.label,
    required this.color,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: SizedBox(
        width: MilestoneLayoutGeometry.railWidth,
        child: TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.all(0),
            minimumSize: const Size(
              0,
              0,
            ),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          onPressed: onPressed,
          child: SizedBox(
            width: MilestoneLayoutGeometry.railLineWidth,
            height: double.infinity,
            child: ColoredBox(
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
