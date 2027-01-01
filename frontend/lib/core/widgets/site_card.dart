import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class SiteCard extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;
  final Color shadowColor;
  final Offset shadowOffset;

  const SiteCard({
    required this.child,
    required this.shadowColor,
    this.backgroundColor = Colors.white,
    this.shadowOffset = const Offset(
      6,
      6,
    ),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(
          color: AppColors.ink,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            offset: shadowOffset,
          ),
        ],
      ),
      child: child,
    );
  }
}
