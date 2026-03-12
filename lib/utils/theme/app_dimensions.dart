import 'package:flutter/material.dart';

class AppDimensions {
  static const double baseWidth = 430.0; // iPhone 16 Pro width

  static double _scale(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth / baseWidth;
  }

  // Font sizes
  static double heading1(BuildContext context) => 24.0 * _scale(context);
  static double heading2(BuildContext context) => 20.0 * _scale(context);
  static double bodyText(BuildContext context) => 16.0 * _scale(context);

  // Padding
  static double screenPadding(BuildContext context) => 16.0 * _scale(context);
  static double screenPaddingSmall(BuildContext context) =>
      12.0 * _scale(context);
  static double screenPaddingExtraSmall(BuildContext context) =>
      8.0 * _scale(context);

  static double cardPadding(BuildContext context) => 12.0 * _scale(context);
  static double buttonPadding(BuildContext context) => 8.0 * _scale(context);
  static double topPadding(BuildContext context) => 50.0 * _scale(context);

  // Margin, borderRadius, etc.
  static double defaultMargin(BuildContext context) => 16.0 * _scale(context);
  static double borderRadius(BuildContext context) => 8.0 * _scale(context);

  // Linear progress indicator
  static double linearProgressIndicatorHeight(BuildContext context) =>
      5.0 * _scale(context);
  static double linearProgressIndicatorRadius(BuildContext context) =>
      20.0 * _scale(context);
}
