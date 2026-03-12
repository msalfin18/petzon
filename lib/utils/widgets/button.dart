import 'package:flutter/material.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';

import 'package:petzon/utils/theme/app_colors.dart';

class GlobalButton extends StatelessWidget {
  Color? backgroundcolor;
  Color? textcolor;
  Color? bordercolor;
  BuildContext context;
  String text;
  VoidCallback? ontap;
  double? width;
  double? height;
  TextStyle? style;
  GlobalButton({
    super.key,
    this.backgroundcolor,
    this.bordercolor,
    required this.text,
    this.textcolor,
    this.ontap,
    this.width,
    this.height,
    this.style,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 60,
      child: ElevatedButton(
        onPressed: ontap,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundcolor ?? AppColors.primaryColor,
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular()
          // ),
          side: BorderSide(color: bordercolor ?? AppColors.primaryColor),
        ),
        child: Center(
          child: Align(
            alignment: Alignment.center,
            child: Text(
              text,
              style:
                  style ??
                  AppFontStyle.mediumtextstyle(context, AppColors.whiteColor),
            ),
          ),
        ),
      ),
    );
  }
}
