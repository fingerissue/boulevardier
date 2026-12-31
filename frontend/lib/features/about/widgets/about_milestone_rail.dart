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
        width: 44,
        child: TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.all(0),
            minimumSize: const Size(0, 0),
          ),
          onPressed: onPressed,
          child: SizedBox(
            width: 4,
            height: double.infinity,
            child: ColoredBox(color: color),
          ),
        ),
      ),
    );
  }
}
