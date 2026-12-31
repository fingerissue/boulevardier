import 'package:material_ui/material_ui.dart';

class AboutMilestoneTransition extends StatelessWidget {
  final bool isCollapsed;
  final Widget group;
  final Widget rail;
  final double contentWidth;

  const AboutMilestoneTransition({
    required this.isCollapsed,
    required this.group,
    required this.rail,
    required this.contentWidth,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: isCollapsed
            ? SizedBox.expand(
                key: const ValueKey("rail"),
                child: rail,
              )
            : OverflowBox(
                key: const ValueKey("group"),
                alignment: Alignment.topLeft,
                minWidth: contentWidth,
                maxWidth: contentWidth,
                minHeight: 0,
                maxHeight: double.infinity,
                child: group,
              ),
      ),
    );
  }
}
