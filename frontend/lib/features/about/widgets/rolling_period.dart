import 'package:flutter/widgets.dart';

class RollingPeriod extends StatefulWidget {
  final TextStyle style;

  const RollingPeriod({
    required this.style,
    super.key,
  });

  @override
  State<RollingPeriod> createState() => _RollingPeriodState();
}

class _RollingPeriodState extends State<RollingPeriod>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  double _distance = 0;

  void _startAnimation() {
    if (_controller.isAnimating || _controller.isCompleted) {
      return;
    }

    final screenWidth = MediaQuery.sizeOf(context).width;
    final renderBox = context.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero);

    _distance = screenWidth - position.dx + 16;

    _controller.forward();
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 2600,
      ),
    );

    _animation = _controller.drive(
      CurveTween(
        curve: Curves.easeInCubic,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _startAnimation(),
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) => Opacity(
          opacity: _controller.isCompleted ? 0 : 1,
          child: Transform.translate(
            offset: Offset(
              _animation.value * _distance,
              0,
            ),
            child: child,
          ),
        ),
        child: Text(
          ".",
          style: widget.style,
        ),
      ),
    );
  }
}
