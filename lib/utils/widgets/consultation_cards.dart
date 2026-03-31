import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:petzon/services/date_helper.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/button.dart';
import 'package:petzon/utils/widgets/globalcontainer.dart';
import 'package:petzon/vetpms/model/get/get_consultation.dart';

class ConsultationCard extends StatelessWidget {
  final ConsultationData consultation;
  final VoidCallback onDetailsTap;
  final VoidCallback onFormsTap;
  final VoidCallback onRecordsTap;

  const ConsultationCard({
    Key? key,
    required this.consultation,
    required this.onDetailsTap,
    required this.onFormsTap,
    required this.onRecordsTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final (:day, :month, :year, :weekday) = DateHelper.parseConsultationDate(consultation.date);

    return Padding(
      padding: EdgeInsets.only(bottom: AppPadding.small(context)),
      child: Globalcontainer(
        height: AppSize.mediumlarge(context),
        isShadow: true,
        bordercolor: AppColors.secondaryColor,
        child: Column(
          children: [
            _ConsultationHeader(
              day: day,
              month: month,
              year: year,
              weekday: weekday,
              patientName: consultation.patientName,
              vetName: consultation.vetName,
            ),
            _ConsultationButtons(
              onDetailsTap: onDetailsTap,
              onFormsTap: onFormsTap,
              onRecordsTap: onRecordsTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _ConsultationHeader extends StatelessWidget {
  final String day;
  final String month;
  final String year;
  final String weekday;
  final String patientName;
  final String? vetName;

  const _ConsultationHeader({
    required this.day,
    required this.month,
    required this.year,
    required this.weekday,
    required this.patientName,
    required this.vetName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.small(context),
        vertical: AppPadding.small(context),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DateContainer(
            day: day,
            weekday: weekday,
          ),
          SizedBox(width: AppSize.xxxSmall(context)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        patientName,
                        style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      "$month $year",
                      style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
                    ),
                  ],
                ),
                SizedBox(height: AppSize.xxxSmall(context)),
                Text(
                  vetName ?? '',
                  style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DateContainer extends StatelessWidget {
  final String day;
  final String weekday;

  const _DateContainer({
    required this.day,
    required this.weekday,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.sixtyfive(context),
      width: AppSize.sixtyfive(context),
      decoration: BoxDecoration(
        color: AppColors.greyColor.withOpacity(0.1),
        borderRadius: AppCurves.small(context),
        border: Border.all(color: AppColors.greyColor.withOpacity(0.5)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.small(context)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              day,
              style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
            ),
            Text(
              weekday,
              style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConsultationButtons extends StatelessWidget {
  final VoidCallback onDetailsTap;
  final VoidCallback onFormsTap;
  final VoidCallback onRecordsTap;

  const _ConsultationButtons({
    required this.onDetailsTap,
    required this.onFormsTap,
    required this.onRecordsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.small(context)),
      child: Row(
        children: [
          GlobalButton(
            ontap: onDetailsTap,
            height: AppSize.forty(context),
            width: AppSize.medium(context),
            backgroundcolor: AppColors.secondaryColor,
            bordercolor: AppColors.secondaryColor,
            textcolor: AppColors.whiteColor,
            text: 'Details',
            style: AppFontStyle.smalltextstyle(context, AppColors.whiteColor),
            context: context,
          ),
          SizedBox(width: AppPadding.small(context)),
          GlobalButton(
            height: AppSize.forty(context),
            width: double.infinity,
            backgroundcolor: AppColors.whiteColor,
            bordercolor: AppColors.primaryColor,
            textcolor: AppColors.whiteColor,
            ontap: onFormsTap,
            text: 'Forms',
            style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
            context: context,
          ),
          SizedBox(width: AppPadding.small(context)),
          GlobalButton(
            height: AppSize.forty(context),
            width: double.infinity,
            backgroundcolor: AppColors.primaryColor,
            bordercolor: AppColors.primaryColor,
            textcolor: AppColors.whiteColor,
            ontap: onRecordsTap,
            text: 'Records',
            style: AppFontStyle.smalltextstyle(context, AppColors.whiteColor),
            context: context,
          ),
        ],
      ),
    );
  }
}