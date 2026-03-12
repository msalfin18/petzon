import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:petzon/basicpages/bottombar/bottom_bar.dart';
import 'package:petzon/ecommerce/controller/post/contoller.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/snackbar/snack.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/widgets/button.dart';

class EmailOtp extends StatefulWidget {
  final String email;

  const EmailOtp({super.key, required this.email});

  @override
  State<EmailOtp> createState() => _EmailOtpState();
}

class _EmailOtpState extends State<EmailOtp> {
  final ApiController controller = Get.find<ApiController>();
  final LanguageController languageController = Get.find<LanguageController>();

  int _secondsRemaining = 30;
  Timer? _timer;

  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  void startCountdown() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startCountdown();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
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
                    widget.email,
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
                        width: MediaQuery.of(context).size.width * 0.12,
                        child: TextFormField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (value) {
                            if (value.length == 1 && index < 5) {
                              _focusNodes[index + 1].requestFocus();
                            }

                            if (value.isEmpty && index > 0) {
                              _focusNodes[index - 1].requestFocus();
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

                  const SizedBox(height: 32),

                  /// VERIFY BUTTON
                  Obx(() {
                    if (controller.isLoading.value) {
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
                          return;
                        } else {
                          Get.to(() => HomebottomBar());
                        }

                        // controller.postFunction(
                        //   model: {
                        //     "email": widget.email,
                        //     "otp": otp,
                        //   },
                        //   api: "your_api",
                        //   funtion: "verify_email_otp",
                        // );
                      },
                      context: context,
                    );
                  }),

                  SizedBox(height: AppPadding.large(context)),

                  Text(
                    isArabic ? "لم تستلم الرمز؟" : "Didn’t receive the code?",
                    style: AppFontStyle.smalltextstyle(
                      context,
                      AppColors.primaryColor,
                    ),
                  ),

                  SizedBox(height: AppPadding.small(context)),

                  GestureDetector(
                    onTap: _secondsRemaining == 0
                        ? () {
                            for (var c in _controllers) {
                              c.clear();
                            }

                            setState(() {
                              _secondsRemaining = 30;
                            });

                            startCountdown();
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
