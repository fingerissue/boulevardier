import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: AppTypography.bodyFont,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.green,
    ),
  );
}
