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

  Globalcontainer({
    super.key,
    this.BorderRadius,
    this.bgcolor,
    this.bordercolor,
    this.height,
    this.child,
    this.width,
    this.textstyle,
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
      ),
      child: child ?? Text(""),
    );
  }
}
