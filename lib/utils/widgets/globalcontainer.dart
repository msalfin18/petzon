import 'package:flutter/material.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';

class Globalcontainer extends StatelessWidget {
  double? height;
  double? width;
  BorderRadiusGeometry? BorderRadius;
  Widget? child;
  Color? bgcolor;
  Color? bordercolor;
  TextStyle? textstyle;
  bool isShadow;

  Globalcontainer({
    super.key,
    this.BorderRadius,
    this.bgcolor,
    this.bordercolor,
    this.height,
    this.child,
    this.width,
    this.textstyle,
    required this.isShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 40,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: bgcolor ?? Colors.white,
        border: Border.all(color: bordercolor ?? AppColors.secondaryColor),
        borderRadius: BorderRadius ?? AppCurves.small(context),
       
     boxShadow: isShadow ? [
      BoxShadow(
        color: Colors.black.withOpacity(0.2),
        blurRadius: 1,
        spreadRadius: 2,
        offset: Offset(0, 0), // important → center shadow (all sides)
      ),
    ] : [],
      ),
      child: child ?? Text(""),
    );
  }
}
