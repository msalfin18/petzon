import 'package:flutter/material.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_size.dart';

class DetailedContainer extends StatelessWidget {
  double? height;
  double? width;
  BorderRadiusGeometry? BorderRadius;
  Widget? child;
  Color? bgcolor;
  Color? bordercolor;
  TextStyle? textstyle;
  bool isShadow;

  DetailedContainer({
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
      height: height ?? AppSize.eighty(context),
      width: width ?? AppSize.ninety(context),
      decoration: BoxDecoration(
        color: bgcolor ?? Colors.white,
        border: Border.all(color: bordercolor ?? AppColors.secondaryColor),
        borderRadius: BorderRadius ?? AppCurves.small(context),
       
     boxShadow: isShadow ? [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 1,
        spreadRadius: 2,
        offset: Offset(0, 0), // important → center shadow (all sides)
      ),
    ] : [],
      ),
      child:  child ?? Text(""),
    );
  }
}