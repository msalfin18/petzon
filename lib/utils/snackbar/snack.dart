import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/theme/app_padding.dart';

class Snack extends GetxController {
  final languageController = Get.find<LanguageController>();

  String get language => languageController.selectedLanguage.value;

  void showOtpSuccessSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green,
      borderRadius: 8,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 32),

      titleText: Text(
        title,
        textDirection: language == "arabic"
            ? TextDirection.rtl
            : TextDirection.ltr,
        textAlign: language == "arabic" ? TextAlign.right : TextAlign.left,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),

      messageText: Text(
        message,
        textDirection: language == "arabic"
            ? TextDirection.rtl
            : TextDirection.ltr,
        textAlign: language == "arabic" ? TextAlign.right : TextAlign.left,
        style: const TextStyle(color: Colors.green),
      ),
    );
  }

  void showFailedSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red,
      borderRadius: 8,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 32),

      titleText: Text(
        title,
        textDirection: language == "arabic"
            ? TextDirection.rtl
            : TextDirection.ltr,
        textAlign: language == "arabic" ? TextAlign.right : TextAlign.left,
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
      ),

      messageText: Text(
        message,
        textDirection: language == "arabic"
            ? TextDirection.rtl
            : TextDirection.ltr,
        textAlign: language == "arabic" ? TextAlign.right : TextAlign.left,
        style: const TextStyle(color: Colors.red),
      ),
    );
  }
}
