import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SiteNavButton extends StatefulWidget {
  final String label;
  final String path;
  final Color backgroundColor;
  final Color foregroundColor;

  const SiteNavButton({
    required this.label,
    required this.path,
    required this.backgroundColor,
    required this.foregroundColor,
    super.key,
  });

  @override
  State<SiteNavButton> createState() => _SiteNavButtonState();
}

class _SiteNavButtonState extends State<SiteNavButton> {
  bool _isHovered = false;
  static const double _tabBorderRadius = 10.0;

  @override
  Widget build(BuildContext context) {
    final bool isActive = widget.path == GoRouterState.of(context).uri.path;

    return MouseRegion(
      onEnter: (event) {
        setState(
          () {
            _isHovered = true;
          },
        );
      },
      onExit: (event) {
        setState(
          () {
            _isHovered = false;
          },
        );
      },
      child: Transform.translate(
        offset: isActive
            ? const Offset(
                0,
                2,
              )
            : const Offset(
                0,
                0,
              ),
        child: AnimatedContainer(
          duration: const Duration(
            milliseconds: 180,
          ),
          curve: Curves.easeOut,
          constraints: BoxConstraints(
            minHeight: _isHovered && !isActive ? 50 : 44,
          ),
          foregroundDecoration: const BoxDecoration(
            border: Border(
              top: BorderSide(
                color: AppColors.ink,
                width: 2,
              ),
              left: BorderSide(
                color: AppColors.ink,
                width: 2,
              ),
              right: BorderSide(
                color: AppColors.ink,
                width: 2,
              ),
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(_tabBorderRadius),
              topRight: Radius.circular(_tabBorderRadius),
            ),
          ),
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: isActive
                  ? AppColors.background
                  : widget.backgroundColor,
              foregroundColor: isActive
                  ? AppColors.ink
                  : widget.foregroundColor,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(_tabBorderRadius),
                  topRight: Radius.circular(_tabBorderRadius),
                ),
              ),
              side: BorderSide.none,
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 20,
              ),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              splashFactory: NoSplash.splashFactory,
            ),
            onPressed: () => context.go(widget.path),
            child: Text(
              widget.label,
              style: AppTypography.label,
            ),
          ),
        ),
      ),
    );
  }
}
