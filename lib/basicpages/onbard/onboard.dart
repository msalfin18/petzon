import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/firebase/login.dart';
import 'package:petzon/basicpages/splash.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/statemanagemnt/onboard_controller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';

class OnboardPage extends StatefulWidget {
  const OnboardPage({super.key});

  @override
  State<OnboardPage> createState() => _OnboardPageState();
}

class _OnboardPageState extends State<OnboardPage> {
  final languageController = Get.find<LanguageController>();
  final onboardController = Get.find<OnboardController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isArabic = languageController.selectedLanguage.value == "arabic";

      return Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          body: Padding(
            padding: EdgeInsets.all(AppPadding.large(context)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Title
                Text(
                  isArabic ? "مرحبًا بك" : "Welcome",
                  textAlign: isArabic ? TextAlign.right : TextAlign.left,
                  style: AppFontStyle.xxlargetextstyle(
                    context,
                    AppColors.primaryColor,
                  ),
                ),

                SizedBox(height: AppPadding.large(context)),

                /// Image
                Image.asset('asset/imges/onboard.png'),

                SizedBox(height: AppPadding.large(context)),

                /// Description
                Text(
                  isArabic
                      ? "نقدم خدمات العيادات البيطرية، والعناية الاحترافية بالحيوانات الأليفة، ومجموعة واسعة من منتجات متجر الحيوانات الأليفة"
                      : "We provide animal clinical services, professional pet grooming, and a wide range of pet shop products",
                  textAlign: isArabic ? TextAlign.center : TextAlign.center,
                  style: AppFontStyle.smalltextstyle(
                    context,
                    AppColors.greyColor,
                  ),
                ),

                SizedBox(height: AppPadding.huge(context)),
              ],
            ),
          ),

          /// Floating Button
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

          floatingActionButton: Padding(
            padding: EdgeInsets.only(
              bottom: AppPadding.huge(context),
              right: isArabic ? 0 : AppPadding.medium(context),
              left: isArabic ? AppPadding.medium(context) : 0,
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: AppCurves.small(context),
                ),
              ),
              onPressed: () {
                onboardController.setviewOnboard(true);
                GetStorage().write('onboarding_done', true);
                Get.offAll(() => const LoginPage());
              },
              child: Padding(
                padding: EdgeInsets.all(AppPadding.medium(context)),
                child: Text(
                  isArabic ? "إنهاء" : "Finish",
                  style: AppFontStyle.mediumtextstyle(
                    context,
                    AppColors.whiteColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
