import 'package:flutter/material.dart';

class AppSize {
  static const double baseWidth = 430.0;

  static double _scale(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth / baseWidth;
  }
  static double xxxSmall(BuildContext context) => 10 * _scale(context);
  static double extraSmall(BuildContext context) => 30 * _scale(context);
  static double forty(BuildContext context) => 40 * _scale(context);
  static double fifty(BuildContext context) => 50 * _scale(context);
  static double small(BuildContext context) => 60 * _scale(context);
  static double sixtyfive(BuildContext context) => 60 * _scale(context);
  static double eighty(BuildContext context) => 70 * _scale(context);
  static double ninety(BuildContext context) => 90 * _scale(context);
  static double medium(BuildContext context) => 100 * _scale(context);
  static double mediumlarge(BuildContext context) => 130 * _scale(context);
  static double large(BuildContext context) => 150 * _scale(context);
  static double extraLarge(BuildContext context) => 200 * _scale(context);
  static double huge(BuildContext context) => 300 * _scale(context);
  static double extraHuge(BuildContext context) => 400 * _scale(context);
}
