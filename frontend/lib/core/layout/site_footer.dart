import 'package:boulevardier/core/layout/site_footer_graphic.dart';
import 'package:boulevardier/core/layout/site_footer_link.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.red,
        border: Border(
          top: BorderSide(
            color: AppColors.ink,
            width: 2,
          ),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageHorizontal,
                  32,
                  0,
                  32,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Fingerissue.",
                      style: AppTypography.display.copyWith(
                        fontSize: 56,
                        color: AppColors.background,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      children: [
                        SiteFooterLink(
                          label: "GITHUB",
                          uri: Uri.parse("https://github.com/fingerissue"),
                        ),
                        const SizedBox(
                          width: 24,
                        ),
                        SiteFooterLink(
                          label: "VELOG",
                          uri: Uri.parse("https://velog.io/@fingerissue"),
                        ),
                        const SizedBox(
                          width: 24,
                        ),
                        SiteFooterLink(
                          label: "EMAIL",
                          uri: Uri.parse("mailto:fingerissue@gmail.com"),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 48,
                    ),
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.background.withValues(
                        alpha: 0.5,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Copyright 2026 Fingerissue. ALL RIGHTS RESERVED.",
                          style: AppTypography.label.copyWith(
                            fontSize: 12,
                            color: AppColors.background,
                          ),
                        ),
                        Text(
                          "PRIVACY",
                          style: AppTypography.label.copyWith(
                            fontSize: 12,
                            color: AppColors.background,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Expanded(
              flex: 1,
              child: SiteFooterGraphic(),
            ),
          ],
        ),
      ),
    );
  }
}
