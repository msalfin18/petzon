import 'package:flutter/material.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_padding.dart';

class AppointmentDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const AppointmentDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: AppPadding.baseWidth / 3.5,
          child: Text(
            label,
            style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
          ),
        ),
        Flexible(
          child: Text(
            value,
            softWrap: true,
            overflow: TextOverflow.visible,
            style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
          ),
        ),
      ],
    );
  }
}