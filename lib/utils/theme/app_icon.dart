import 'package:flutter/material.dart';

class AppIconSize {
  static const double baseWidth = 430.0;

  static double _scale(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth / baseWidth;
  }

  static double extraSmall(BuildContext context) => 12 * _scale(context);
  static double small(BuildContext context) => 16 * _scale(context);
  static double medium(BuildContext context) => 20 * _scale(context);
  static double large(BuildContext context) => 24 * _scale(context);
  static double extraLarge(BuildContext context) => 32 * _scale(context);
  static double huge(BuildContext context) => 40 * _scale(context);
  static double extrahuge(BuildContext context) => 60 * _scale(context);
}
