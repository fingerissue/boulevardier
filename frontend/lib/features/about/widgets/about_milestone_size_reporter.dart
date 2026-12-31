import 'package:material_ui/material_ui.dart';

class AboutMilestoneSizeReporter extends StatefulWidget {
  final Widget child;
  final ValueChanged<double> onHeightChanged;

  const AboutMilestoneSizeReporter({
    required this.child,
    required this.onHeightChanged,
    super.key,
  });

  @override
  State<AboutMilestoneSizeReporter> createState() =>
      _AboutMilestoneSizeReporterState();
}

class _AboutMilestoneSizeReporterState
    extends State<AboutMilestoneSizeReporter> {
  double? _previousHeight;

  void _reportHeight() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final height = context.size?.height;

      if (height == null || height == _previousHeight) {
        return;
      }

      _previousHeight = height;
      widget.onHeightChanged(height);
    });
  }

  @override
  Widget build(BuildContext context) {
    _reportHeight();
    return widget.child;
  }
}
