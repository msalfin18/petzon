import 'package:flutter/material.dart';

class AppCurves {
  static const double baseWidth = 430.0;

  static double _scale(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth / baseWidth;
  }

  static BorderRadius extraSmall(BuildContext context) =>
      BorderRadius.circular(4 * _scale(context));
  static BorderRadius small(BuildContext context) =>
      BorderRadius.circular(8 * _scale(context));
  static BorderRadius ten(BuildContext context) =>
      BorderRadius.circular(10 * _scale(context));
  static BorderRadius medium(BuildContext context) =>
      BorderRadius.circular(16 * _scale(context));
  static BorderRadius large(BuildContext context) =>
      BorderRadius.circular(24 * _scale(context));
  static BorderRadius extraLarge(BuildContext context) =>
      BorderRadius.circular(32 * _scale(context));
  static BorderRadius huge(BuildContext context) =>
      BorderRadius.circular(48 * _scale(context));
}
