import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:petzon/basicpages/email_verification.dart';
import 'package:petzon/ecommerce/controller/post/contoller.dart';
import 'package:petzon/firebase/phonnumber_auth.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/snackbar/snack.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/widgets/button.dart';

class PhoneOTPVerification extends StatefulWidget {
  final String verificationId;
  final String phoneNumber;

  const PhoneOTPVerification({
    super.key,
    required this.verificationId,
    required this.phoneNumber,
  });

  @override
  State<PhoneOTPVerification> createState() => _PhoneOTPVerificationState();
}

class _PhoneOTPVerificationState extends State<PhoneOTPVerification> {
  final ApiController controller = Get.find<ApiController>();
  final LanguageController languageController = Get.find<LanguageController>();
  final PhoneAuthController getauthController = Get.find<PhoneAuthController>();
  final PhoneAuthController authController = Get.put(PhoneAuthController());

  bool get isArabic => languageController.selectedLanguage.value == "arabic";

  int _secondsRemaining = 30;
  Timer? _timer;

  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  void startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String formatTime(int seconds) {
    return '00:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> _verifyOTP() async {
    String otp = _controllers.map((e) => e.text).join();

    await getauthController.signInWithOTP(otp);

    if (getauthController.isverifySuccess.value == 'true') {
      Snack().showOtpSuccessSnackbar(
        isArabic ? "نجاح" : "Success",
        isArabic ? "تم التحقق من الرمز بنجاح!" : "OTP Verified Successfully!",
      );

      Get.to(() => EmailVerificationPage());
    } else if (getauthController.isverifySuccess.value == 'false') {
      Snack().showFailedSnackbar(
        isArabic ? "خطأ" : "OTP Verification Failed",
        getauthController.errorE.value,
      );
    }
  }

  Future<void> _resendOTP() async {
    debugPrint('start sent otp');

    await authController.resendPhoneNumber(widget.phoneNumber);

    if (authController.isresendSuccess.value == 'true') {
      debugPrint('get back wowwww');

      Snack().showOtpSuccessSnackbar(
        languageController.selectedLanguage.value == "arabic"
            ? "نجاح"
            : "Success",
        languageController.selectedLanguage.value == "arabic"
            ? "تم إرسال رمز التحقق بنجاح!"
            : "OTP Sent Successfully!",
      );
    } else if (authController.isresendSuccess.value == 'false') {
      Snack().showFailedSnackbar(
        languageController.selectedLanguage.value == "arabic"
            ? "فشل"
            : "Failed",
        languageController.selectedLanguage.value == "arabic"
            ? "رقم الهاتف صالح!"
            : "OTP Sent Failed!",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isArabic = languageController.selectedLanguage.value == "arabic";

      return Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppPadding.large(context)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// TITLE
                  Text(
                    isArabic ? "التحقق من الرمز" : "OTP VERIFICATION",
                    textAlign: TextAlign.center,
                    style: AppFontStyle.xxlargetextstyle(
                      context,
                      AppColors.primaryColor,
                    ),
                  ),

                  SizedBox(height: AppPadding.small(context)),

                  Text(
                    isArabic
                        ? "تم إرسال رمز التحقق إلى"
                        : "An authentication code has been sent to",
                    textAlign: TextAlign.center,
                    style: AppFontStyle.smalltextstyle(
                      context,
                      AppColors.greyColor,
                    ),
                  ),

                  SizedBox(height: AppPadding.small(context)),

                  Text(
                    widget.phoneNumber,
                    textAlign: TextAlign.center,
                    style: AppFontStyle.mediumtextstyle(
                      context,
                      AppColors.secondaryColor,
                    ),
                  ),
                  SizedBox(height: AppPadding.large(context)),

                  /// OTP BOXES
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(6, (index) {
                      return SizedBox(
                        width: MediaQuery.of(context).size.width * 0.11,
                        child: TextFormField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          onChanged: (value) {
                            if (value.isNotEmpty && index < 5) {
                              FocusScope.of(
                                context,
                              ).requestFocus(_focusNodes[index + 1]);
                            } else if (value.isEmpty && index > 0) {
                              FocusScope.of(
                                context,
                              ).requestFocus(_focusNodes[index - 1]);
                            }
                          },
                          decoration: InputDecoration(
                            counterText: '',
                            border: OutlineInputBorder(
                              borderRadius: AppCurves.small(context),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: AppPadding.large(context)),

                  /// VERIFY BUTTON
                  Obx(() {
                    if (getauthController.isLoading.value) {
                      return const CircularProgressIndicator();
                    }

                    return GlobalButton(
                      text: isArabic ? "تحقق" : "Verify",
                      ontap: () {
                        String otp = _controllers.map((e) => e.text).join();

                        if (otp.length != 6) {
                          Snack().showFailedSnackbar(
                            isArabic ? "خطأ" : "Error",
                            isArabic ? "أدخل الرمز كاملاً" : "Enter full OTP",
                          );
                        } else {
                          print(otp);
                          _verifyOTP();

                          // authController.isotpSentSucess.value = true;
                        }
                      },
                      context: context,
                    );
                  }),

                  const SizedBox(height: 20),

                  Text(
                    isArabic ? "لم تستلم الرمز؟" : "Didn’t receive the code?",
                    style: AppFontStyle.smalltextstyle(
                      context,
                      AppColors.primaryColor,
                    ),
                  ),

                  const SizedBox(height: 5),

                  GestureDetector(
                    onTap: _secondsRemaining == 0
                        ? () async {
                            setState(() => _secondsRemaining = 30);
                            startCountdown();
                            await _resendOTP();
                          }
                        : null,
                    child: Text(
                      _secondsRemaining > 0
                          ? isArabic
                                ? "إعادة الإرسال خلال ${formatTime(_secondsRemaining)}"
                                : "Resend in ${formatTime(_secondsRemaining)}"
                          : isArabic
                          ? "إعادة إرسال الرمز"
                          : "Resend Code",
                      style: AppFontStyle.smalltextstyle(
                        context,
                        AppColors.secondaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
