import 'package:boulevardier/theme/app_colors.dart';
import 'package:flutter/painting.dart';

class AppTypography {
  static const String displayFont = 'BricolageGrotesque';
  static const String bodyFont = 'WantedSans';

  static const TextStyle display = TextStyle(
    fontFamily: displayFont,
    fontSize: 64,
    fontWeight: FontWeight(700),
  );

  static const TextStyle heading = TextStyle(
    fontFamily: displayFont,
    fontSize: 36,
    fontWeight: FontWeight(700),
  );

  static const TextStyle body = TextStyle(
    fontFamily: bodyFont,
    fontSize: 16,
    fontWeight: FontWeight(400),
  );

  static const TextStyle label = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    fontWeight: FontWeight(600),
  );

  static const TextStyle wordmark = TextStyle(
    fontFamily: bodyFont,
    fontSize: 24,
    fontWeight: FontWeight(700),
    letterSpacing: -0.8,
    color: AppColors.ink,
  );

  static const TextStyle cardDescription = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    fontWeight: FontWeight(400),
    height: 1.5,
  );

  static const TextStyle eyebrow = TextStyle(
    fontFamily: bodyFont,
    fontSize: 11,
    fontWeight: FontWeight(600),
    letterSpacing: 1.2,
  );
}
