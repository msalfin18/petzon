import 'package:flutter/material.dart';

class AppFontSizes {
  static const double baseWidth = 430.0; // iPhone 16 Pro width

  static double _scale(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth / baseWidth;
  }

  static double xs(BuildContext context) => 10 * _scale(context);
  static double twelve(BuildContext context) => 12 * _scale(context);
  static double s(BuildContext context) => 14 * _scale(context);
  static double m(BuildContext context) => 16 * _scale(context);
  static double l(BuildContext context) => 18 * _scale(context);
  static double xl(BuildContext context) => 20 * _scale(context);
  static double xxl(BuildContext context) => 32 * _scale(context);
}
