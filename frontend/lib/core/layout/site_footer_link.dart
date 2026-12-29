import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/link.dart';

class SiteFooterLink extends StatelessWidget {
  final String label;
  final Uri uri;

  const SiteFooterLink({
    required this.label,
    required this.uri,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Link(
      uri: uri,
      target: LinkTarget.blank,
      builder: (context, openLink) => TextButton(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.background,
          padding: const EdgeInsets.all(0),
        ),
        onPressed: openLink,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTypography.label,
            ),
            const SizedBox(
              width: 4,
            ),
            const Icon(
              Icons.arrow_outward,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
