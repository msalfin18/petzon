import 'package:flutter/material.dart';

class AppPadding {
  static const double baseWidth = 430.0;

  static double _scale(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth / baseWidth;
  }

  static double extraSmall(BuildContext context) => 6 * _scale(context);
  static double small(BuildContext context) => 8 * _scale(context);
  static double ten(BuildContext context) => 10 * _scale(context);
  static double medium(BuildContext context) => 16 * _scale(context);
  static double large(BuildContext context) => 24 * _scale(context);
  static double extraLarge(BuildContext context) => 32 * _scale(context);
  static double huge(BuildContext context) => 48 * _scale(context);
}
