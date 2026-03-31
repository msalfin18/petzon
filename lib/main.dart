import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/basicpages/bottombar/bottom_bar.dart';
import 'package:petzon/basicpages/email_verification.dart';
import 'package:petzon/basicpages/payment/paymentpage.dart';
import 'package:petzon/basicpages/splash.dart';
import 'package:petzon/ecommerce/controller/post/contoller.dart';
import 'package:petzon/firebase/login.dart';
import 'package:petzon/firebase/phone_otp_verification.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/statemanagemnt/onboard_controller.dart';
import 'package:petzon/utils/app_notications/local_notificatio.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:petzon/vetpms/views/recent_visit.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize Controllers globally
    Get.put(ApiController());
    Get.put(LanguageController());
    Get.put(OnboardController());

    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,

        // 🔵 Global Card Border
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(borderRadius: AppCurves.small(context)),
        ),

        // 🔵 Global Elevated Button Border
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: AppCurves.small(context),
            ),
          ),
        ),

        // 🔵 Global Outlined Button Border
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: AppCurves.small(context),
            ),
          ),
        ),

        // 🔵 Global Text Button Border
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: AppCurves.small(context),
            ),
          ),
        ),

        // 🔵 Global Input Field Border
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: AppCurves.small(context)),
          enabledBorder: OutlineInputBorder(
            borderRadius: AppCurves.small(context),
            borderSide: const BorderSide(color: AppColors.primaryColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppCurves.small(context),
            borderSide: const BorderSide(
              color: AppColors.secondaryColor,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: AppCurves.small(context),
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: AppCurves.small(context),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
        ),

        // 🔵 Global Dialog Border
        dialogTheme: DialogThemeData(
          shape: RoundedRectangleBorder(borderRadius: AppCurves.small(context)),
        ),

        // 🔵 Global BottomSheet Border
        bottomSheetTheme: BottomSheetThemeData(
          shape: RoundedRectangleBorder(borderRadius: AppCurves.small(context)),
        ),
      ),
      home: SplashPage()
    );
  }
}
