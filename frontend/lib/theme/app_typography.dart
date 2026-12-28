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
}
