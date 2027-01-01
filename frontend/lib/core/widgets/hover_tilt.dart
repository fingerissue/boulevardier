import 'package:material_ui/material_ui.dart';

class HoverTilt extends StatefulWidget {
  final Widget child;
  final double angle;

  const HoverTilt({
    required this.child,
    this.angle = 1.5,
    super.key,
  });

  @override
  State<HoverTilt> createState() => _HoverTiltState();
}

class _HoverTiltState extends State<HoverTilt> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) => setState(
        () {
          _isHovered = true;
        },
      ),
      onExit: (event) => setState(
        () {
          _isHovered = false;
        },
      ),
      child: AnimatedRotation(
        turns: _isHovered ? widget.angle / 360 : 0,
        duration: const Duration(
          milliseconds: 220,
        ),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
