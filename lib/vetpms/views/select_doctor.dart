import 'package:flutter/material.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/vetpms/controller/get/controller.dart';

class SelectDoctor  {
  
  
  void showDoctorDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: AppCurves.small(context),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: AppPadding.huge(context), horizontal: AppPadding.large(context)),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Clinical
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                // Handle Clinical tap
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffF6F6F6),
                  border: Border.all(color: AppColors.primaryColor.withOpacity(0.1)),
                  borderRadius: AppCurves.small(context),
                ),
                child: Padding(
                  padding: EdgeInsets.all(AppPadding.medium(context)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                  
                        height: AppSize.medium(context),
                        width: AppSize.medium(context),
                        padding: EdgeInsets.all(AppPadding.large(context)),
                        decoration: BoxDecoration(
                        
                          borderRadius: AppCurves.small(context),
                          image: const DecorationImage(
                            image: AssetImage("asset/services/clinical.png"),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      // SizedBox(height: AppPadding.small(context)),
                      Text(
                        "Clinical",
                        style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(width: AppPadding.small(context)),

            // Grooming
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                // Handle Grooming tap
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffF6F6F6),
                  border: Border.all(color: AppColors.primaryColor.withOpacity(0.1)),
                  borderRadius: AppCurves.small(context),
                ),
                child: Padding(
                  padding: EdgeInsets.all(AppPadding.medium(context)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: AppSize.medium(context),
                        width: AppSize.medium(context),
                      decoration: BoxDecoration(
                        borderRadius: AppCurves.small(context),
                        image: const DecorationImage(
                          image: AssetImage("asset/services/grooming.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    
                    Text(
                      "Grooming",
                      style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                    ),
                  ],
                ),
              ),
            ),
            )
          ],
        ),
      );
    },
  );
}




}