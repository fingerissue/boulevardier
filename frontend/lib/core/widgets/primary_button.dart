import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool inverted;

  const PrimaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.inverted = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: inverted ? AppColors.background : AppColors.ink,
        foregroundColor: inverted ? AppColors.ink : AppColors.background,
        textStyle: AppTypography.label,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(6)),
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 20,
        ),
        splashFactory: NoSplash.splashFactory,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          const SizedBox(
            width: 8,
          ),
          Icon(
            icon,
            size: 16,
          ),
        ],
      ),
    );
  }
}
