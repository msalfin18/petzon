import 'package:fetch_mobile_numbers/sim_card/sim_card_info.dart';
import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:fetch_mobile_numbers/fetch_mobile_numbers.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:petzon/basicpages/emailotp.dart';

import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/snackbar/snack.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/validations/textfield_validations.dart';
import 'package:petzon/utils/widgets/button.dart';

class EmailVerificationPage extends StatefulWidget {
  const EmailVerificationPage({super.key});

  @override
  State<EmailVerificationPage> createState() => _EmailVerificationPageState();
}

class _EmailVerificationPageState extends State<EmailVerificationPage> {
  final TextEditingController _emailController = TextEditingController();
  final languageController = Get.find<LanguageController>();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
  }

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
              children: [
                /// Title
                Text(
                  isArabic ? "تحقق من البريد الالكتروني" : "Verify Email",
                  style: AppFontStyle.xxlargetextstyle(
                    context,
                    AppColors.primaryColor,
                  ),
                ),

                /// Subtitle
                Text(
                  isArabic
                      ? "أدخل البريد الالكتروني"
                      : "Enter your email to verify",
                  style: AppFontStyle.smalltextstyle(
                    context,
                    AppColors.greyColor,
                  ),
                ),

                SizedBox(height: AppPadding.huge(context)),

                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: isArabic ? "البريد الالكتروني" : "Email Address",
                    hintStyle: AppFontStyle.mediumtextstyle(
                      context,
                      AppColors.greyColor,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: AppCurves.medium(context),
                    ),
                  ),
                ),

                SizedBox(height: AppPadding.large(context)),

                /// Button
                GlobalButton(
                  text: isArabic ? "إرسال رمز التحقق" : "Send OTP",
                  style: AppFontStyle.mediumtextstyle(
                    context,
                    AppColors.whiteColor,
                  ),
                  context: context,
                  ontap: () {
                    String? error = Validators.email(_emailController.text);

                    if (error != null) {
                      Snack().showFailedSnackbar(
                        isArabic ? "خطأ" : "Error",
                        error,
                      );
                    } else {
                      Snack().showOtpSuccessSnackbar(
                        isArabic ? "نجاح" : "Success",
                        isArabic ? "رقم الهاتف صالح!" : "Email is valid!",
                      );

                      Get.to(() => EmailOtp(email: _emailController.text));
                    }
                  },
                  backgroundcolor: AppColors.primaryColor,
                  bordercolor: AppColors.primaryColor,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
