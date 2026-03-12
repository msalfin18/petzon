import 'package:flutter/material.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_padding.dart';

class GlobalOutlinedbutton extends StatelessWidget {
  Color? bgcolor;
  Widget? widget;
  VoidCallback? ontap;
  Color? textcolor;
  Color? bordercolor;
  GlobalOutlinedbutton({
    super.key,
    required this.bgcolor,
    required this.widget,
    required this.ontap,
    this.textcolor,
    this.bordercolor,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: AppColors.secondaryColor),
        backgroundColor: bgcolor,
      ),
      onPressed: ontap,
      child: Padding(
        padding: EdgeInsets.all(AppPadding.medium(context)),
        child: widget,
      ),
    );
  }
}
