import 'package:fetch_mobile_numbers/sim_card/sim_card_info.dart';
import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:fetch_mobile_numbers/fetch_mobile_numbers.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:petzon/basicpages/onbard/controller/post/controller.dart';
import 'package:petzon/basicpages/onbard/controller/post/models/error.dart';
import 'package:petzon/basicpages/onbard/controller/post/models/login.dart';
import 'package:petzon/firebase/phone_otp_verification.dart';
import 'package:petzon/firebase/phonnumber_auth.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/snackbar/snack.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/validations/textfield_validations.dart';
import 'package:petzon/utils/widgets/button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _mobileController = TextEditingController();
  final languageController = Get.find<LanguageController>();
  // final PhoneAuthController authController = Get.put(PhoneAuthController());
  // final PhoneAuthController getauthController = Get.find<PhoneAuthController>();
  final AuthController authController = Get.put(AuthController());



  String? fcmToken;
  String _selectedCountryCode = "+91";
  String _selectedCountryFlag = "🇮🇳";
  String _selectedCountryCodeName = "in";
  List<SimCard> _simCards = [];
  bool _isLoading = false;

  Future<void> _sendOTP() async {
  debugPrint('start send otp');
String countryCode = _selectedCountryCode.replaceAll('+', '');
print('------------------------------------');
print(countryCode);
  final request = LoginRequestModel(
    mobile: _mobileController.text,
    ccode: countryCode,
    geo: _selectedCountryCodeName.toLowerCase(),
    deviceId: '12222',
    fcmToken: fcmToken ?? "",
  );

  final result = await authController.authfuntion(request, "sendotp");

  if (result is LoginResponseModel) {
    debugPrint("OTP sent success");

    Snack().showOtpSuccessSnackbar(
      languageController.selectedLanguage.value == "arabic"
          ? "نجاح"
          : "Success",
      languageController.selectedLanguage.value == "arabic"
          ? "تم إرسال رمز التحقق بنجاح!"
          : "OTP Sent Successfully!",
    );

    Get.to(
      () => PhoneOTPVerification(
         ccode: countryCode, 
          deviceId: '12222',
          phoneNumber: _mobileController.text,
          geo: _selectedCountryCodeName.toLowerCase(),
          )
    );
  }

  else if (result is ErrorModel) {
    Snack().showFailedSnackbar(
      languageController.selectedLanguage.value == "arabic"
          ? "فشل"
          : "Failed",
      result.message ?? "Something went wrong",
    );
  }
}


  @override
  void initState() {
    super.initState();
    _getFCMToken();
    _initSimData();
  }

  Future<void> _getFCMToken() async {
    final storage = GetStorage();
     fcmToken = storage.read('fcm_token');
  }

  /// Request permissions and fetch SIM cards
  Future<void> _initSimData() async {
    setState(() => _isLoading = true);
    final storage = GetStorage();
    String? fcmToken = storage.read('fcm_token');

    try {
      Map<Permission, PermissionStatus> statuses = await [
        Permission.phone,
        Permission.sms,
        Permission.contacts,
      ].request();

      if (statuses[Permission.phone]!.isGranted) {
        await _fetchSims();
      }
    } catch (e) {
      debugPrint("SIM Fetch Error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _fetchSims() async {
    try {
      final fetchMobileNumbers = FetchMobileNumbers();
      List<SimCard> sims = await fetchMobileNumbers.getMobileNumbers();

      if (!mounted) return;

      setState(() {
        _simCards = sims;
      });
    } on PlatformException catch (e) {
      debugPrint("Platform Exception: $e");
    } catch (e) {
      debugPrint("Error fetching SIMs: $e");
    }
  }

  void _onSimTap(SimCard sim) {
    String number = sim.number ?? "";
    number = number.replaceAll(RegExp(r'[^0-9+]'), '');

    if (_selectedCountryCode == "+91") {
      if (number.length >= 10) {
        number = number.substring(number.length - 10);
      }
    } else {
      if (number.startsWith(_selectedCountryCode)) {
        number = number.replaceFirst(_selectedCountryCode, "");
      } else if (number.startsWith("+")) {
        number = number.replaceFirst(RegExp(r'^\+\d{1,3}'), '');
      }
    }

    setState(() {
      _mobileController.text = number.trim();
    });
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
                  isArabic ? "تسجيل الدخول" : "Login",
                  style: AppFontStyle.xxlargetextstyle(
                    context,
                    AppColors.primaryColor,
                  ),
                ),

                // const SizedBox(height: 8),

                /// Subtitle
                Text(
                  isArabic
                      ? "أدخل رقم هاتفك لتسجيل الدخول"
                      : "Enter your phone number to login",
                  style: AppFontStyle.smalltextstyle(
                    context,
                    AppColors.greyColor,
                  ),
                ),

                SizedBox(height: AppPadding.extraLarge(context)),

                /// SIM Section
                if (_isLoading)
                  const CircularProgressIndicator()
                else if (_simCards.isNotEmpty)
                  _buildSimSelector()
                else
                  _buildNoSimNote(isArabic),

                const SizedBox(height: 25),

                /// Phone Input
                Row(
                  children: [
                    _buildCountryPicker(),
                    SizedBox(width: AppPadding.ten(context)),
                    Expanded(child: _buildNumberInput(isArabic)),
                  ],
                ),

                SizedBox(height: AppPadding.ten(context)),

                Obx(() {
                  bool isLoading = authController.isLoading.value;
                  return isLoading
                      ? const CircularProgressIndicator()
                      : GlobalButton(
                          text: (isArabic ? "إرسال رمز التحقق" : "Send OTP"),
                          style: AppFontStyle.mediumtextstyle(
                            context,
                            AppColors.whiteColor,
                          ),
                          context: context,
                          ontap: isLoading
                              ? null
                              : () {
                                  String? error =
                                      Validators.validatePhoneWithCountryCode(
                                        _selectedCountryCode,
                                        _mobileController.text,
                                      );

                                  if (error != null) {
                                    Snack().showFailedSnackbar(
                                      isArabic ? "خطأ" : "Error",
                                      error,
                                    );
                                  } else {
                                    debugPrint('validated');
                                    _sendOTP();
                                  }
                                },
                          backgroundcolor: isLoading
                              ? AppColors.primaryColor.withOpacity(0.6)
                              : AppColors.primaryColor,
                          bordercolor: isLoading
                              ? AppColors.primaryColor.withOpacity(0.6)
                              : AppColors.primaryColor,
                        );
                }),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildSimSelector() {
    return Wrap(
      spacing: 10,
      children: _simCards.map((sim) {
        return ActionChip(
          avatar: Icon(
            Icons.sim_card,
            size: AppIconSize.medium(context),
            color: AppColors.secondaryColor,
          ),
          label: Text(
            "${sim.carrierName}${sim.number != null && sim.number!.isNotEmpty ? ': ${sim.number}' : ''}",
          ),
          onPressed: () => _onSimTap(sim),
          backgroundColor: AppColors.secondaryColor.withOpacity(0.1),
        );
      }).toList(),
    );
  }

  Widget _buildNoSimNote(bool isArabic) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.amber, size: 20),
          SizedBox(width: AppPadding.ten(context)),
          Expanded(
            child: Text(
              isArabic
                  ? "لم يتم اكتشاف أي أرقام SIM تلقائيًا."
                  : "No SIM numbers detected automatically.",
              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountryPicker() {
    return InkWell(
      onTap: () => showCountryPicker(
        context: context,
      onSelect: (c) => setState(() {
  debugPrint("Country Selected: ${c.name}");
  _selectedCountryCode = "+${c.phoneCode}";
  _selectedCountryFlag = c.flagEmoji;
  _selectedCountryCodeName = c.countryCode.toLowerCase();
  print(_selectedCountryCodeName);
}),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: AppCurves.small(context),
        ),
        child: Text("$_selectedCountryFlag $_selectedCountryCode"),
      ),
    );
  }

  Widget _buildNumberInput(bool isArabic) {
    return TextField(
      controller: _mobileController,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        hintText: isArabic ? "رقم الهاتف" : "Phone Number",
        hintStyle: AppFontStyle.mediumtextstyle(context, AppColors.greyColor),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: AppCurves.small(context),
          borderSide: BorderSide(color: AppColors.greyColor),
        ),
      ),
    );
  }
}
