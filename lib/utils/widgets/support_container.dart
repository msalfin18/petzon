import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';

class SupportContainer extends StatelessWidget {
  double? height;
  double? width;
  // Widget child ;
  Widget iconwidget;
  String titletext;
  String messagetext;
  SupportContainer({
    super.key,
    this.height,
    this.width,
    required this.iconwidget,
    required this.messagetext,
    required this.titletext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppPadding.small(context)),
      child: Container(
        height: height ?? null,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          borderRadius: AppCurves.small(context),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppPadding.medium(context)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  iconwidget,
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        titletext,
                        style: AppFontStyle.mediumtextstyle(
                          context,
                          AppColors.primaryColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        messagetext,
                        style: AppFontStyle.smalltextstyle(
                          context,
                          AppColors.greyColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: true,
                      ),
                    ],
                  ),
                ],
              ),

              Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.greyColor,
                size: AppIconSize.small(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
