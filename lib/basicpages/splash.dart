import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:petzon/firebase/login.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:petzon/basicpages/onbard/language.dart';
import 'package:petzon/basicpages/onbard/onboard.dart';
import 'package:petzon/statemanagemnt/location_controler.dart';
import 'package:petzon/statemanagemnt/onboard_controller.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/basicpages/bottombar/bottom_bar.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final LocationController locationController = Get.put(LocationController());
  final OnboardController onboardController = Get.find<OnboardController>();

  @override
  void initState() {
    super.initState();
    _initFCMToken();
    _getLocationAndNavigate();
  }

  Future<void> _initFCMToken() async {
    try {
      final storage = GetStorage();
      
      String? token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        print("FCM Token: $token");
        await storage.write('fcm_token', token);
      }

      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        print("FCM Token Refreshed: $newToken");
        await storage.write('fcm_token', newToken);
      });
    } catch (e) {
      print("Error fetching FCM token: $e");
    }
  }

  Future<void> _getLocationAndNavigate() async {
    bool serviceEnabled;
    LocationPermission permission;

    /// Check service
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _goToNext();
      return;
    }

    /// Check permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _goToNext();
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _goToNext();
      return;
    }

    /// Get position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    double lat = position.latitude;
    double lon = position.longitude;

    /// Convert to address
    List<Placemark> placemarks = await placemarkFromCoordinates(lat, lon);

    Placemark place = placemarks.first;

    /// Save in controller
    locationController.currentLocation(
      lat.toString(),
      lon.toString(),
      place.street ?? "",
      place.subLocality ?? "",
      place.locality ?? "",
      place.subAdministrativeArea ?? "",
      place.administrativeArea ?? "",
      place.postalCode ?? "",
      place.country ?? "",
    );

    print("Latitude: ${locationController.lat.value}");
    print("Longitude: ${locationController.lon.value}");
    print("Country: ${locationController.country.value}");

    /// Wait 3 seconds then navigate
    Future.delayed(const Duration(seconds: 3), () {
      _goToNext();
    });
  }

  void _goToNext() {
    final storage = GetStorage();
    bool? onboardingDone = storage.read<bool>('onboarding_done');
    bool? languageSelected = storage.read<bool>('language_selected');
    String? userToken = storage.read<String>('user_token');

     if (languageSelected == null || languageSelected == false) {
      print("languageSelected: $languageSelected");
      Get.offAll(() => Language());
    } else if (onboardingDone == null || onboardingDone == false) {
      print("onboardingDone: $onboardingDone");
      Get.offAll(() => const OnboardPage());
    }else if (userToken == null || userToken.isEmpty) {
      print("userToken: $userToken");
      Get.offAll(() => const LoginPage());
    } else {
      Get.offAll(() => HomebottomBar());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Padding(
        padding: EdgeInsets.all(AppPadding.medium(context)),
        child: Center(
          child: Image.asset(
            "asset/imges/petzon.png",
            width: double.infinity,
            height: 70,
          ),
        ),
      ),
    );
  }
}
