import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SiteNavButton extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final bool isActive = path == GoRouterState.of(context).uri.path;

    return Transform.translate(
      offset: isActive ? const Offset(0, 2) : const Offset(0, 0),
      child: Container(
        foregroundDecoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.ink, width: 2),
            left: BorderSide(color: AppColors.ink, width: 2),
            right: BorderSide(color: AppColors.ink, width: 2),
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(6),
            topRight: Radius.circular(6),
          ),
        ),
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: isActive ? AppColors.background : backgroundColor,
            foregroundColor: isActive ? AppColors.ink : foregroundColor,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            side: BorderSide.none,
            padding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 20,
            ),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          onPressed: () => context.go(path),
          child: Text(
            label,
            style: AppTypography.label,
          ),
        ),
      ),
    );
  }
}
