import 'package:flutter/material.dart';
import 'package:petzon/utils/theme/app_curves.dart';

class AppDecoration {
  // 🔵 Normal Border
  static BoxDecoration normalBox(BuildContext context) => BoxDecoration(
    color: Colors.white,
    borderRadius: AppCurves.small(context),
    border: Border.all(color: Colors.grey, width: 1),
  );

  // 🔵 Primary Border
  static BoxDecoration primaryBox(BuildContext context) => BoxDecoration(
    color: Colors.white,
    borderRadius: AppCurves.small(context),
    border: Border.all(color: Colors.blue, width: 1.5),
  );

  // 🔵 Error Border
  static BoxDecoration errorBox(BuildContext context) => BoxDecoration(
    color: Colors.white,
    borderRadius: AppCurves.small(context),
    border: Border.all(color: Colors.red, width: 1.5),
  );

  // 🔵 Shadow Box
  static BoxDecoration shadowBox(BuildContext context) => BoxDecoration(
    color: Colors.white,
    borderRadius: AppCurves.small(context),
    boxShadow: [
      BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
    ],
  );
}
