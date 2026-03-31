import 'package:get/get.dart';

class LanguageController extends GetxController {
  var selectedLanguage = "".obs;

  void selectLanguage(String language) {
    selectedLanguage.value = language;
  }
}


class CountryController extends GetxController {
  var selectedCountry = "".obs;

  void selectCountry(String country) {
    selectedCountry.value = country;
  }
}

