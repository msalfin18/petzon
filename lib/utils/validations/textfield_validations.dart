import 'package:get/get.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';

class Validators {
  static bool get isArabic =>
      Get.find<LanguageController>().selectedLanguage.value == "arabic";

  /// ---------------- FIRST NAME ----------------
  static String? firstName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return isArabic
          ? "الاسم الأول لا يمكن أن يكون فارغًا"
          : "First name can't be blank";
    }

    final regex = RegExp(r'^[A-Za-z]+$');
    if (!regex.hasMatch(value.trim())) {
      return isArabic
          ? "يجب أن يحتوي الاسم على أحرف فقط"
          : "Name should contain only letters";
    }

    return null;
  }

  /// ---------------- SECOND NAME ----------------
  static String? secondName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return isArabic
          ? "اسم العائلة لا يمكن أن يكون فارغًا"
          : "Last name can't be blank";
    }

    final regex = RegExp(r'^[A-Za-z]+$');
    if (!regex.hasMatch(value.trim())) {
      return isArabic
          ? "يجب أن يحتوي الاسم على أحرف فقط"
          : "Name should contain only letters";
    }

    return null;
  }

  /// ---------------- EMAIL ----------------
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return isArabic ? "البريد الإلكتروني مطلوب" : "Email Required";
    }

    if (!RegExp(r"^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,}$").hasMatch(value.trim())) {
      return isArabic ? "بريد إلكتروني غير صالح" : "Invalid email";
    }

    return null;
  }

  /// ---------------- DOB ----------------
  static String? dob(String? value) {
    if (value == null || value.isEmpty) {
      return isArabic ? "تاريخ الميلاد مطلوب" : "Date of Birth Required";
    }
    return null;
  }

  /// ---------------- NUMBERS ONLY ----------------
  static String? validateNumbersOnly(String? value) {
    if (value == null || value.trim().isEmpty) {
      return isArabic ? "لا يمكن أن يكون فارغًا" : "Can't be blank";
    }

    final regex = RegExp(r'^[0-9]+$');
    if (!regex.hasMatch(value.trim())) {
      return isArabic ? "يسمح بالأرقام فقط" : "Only numbers are allowed";
    }

    return null;
  }

  /// ---------------- ALPHABETS ONLY ----------------
  static String? validateAlphabetsOnly(
    String? value, {
    bool allowSpaces = true,
  }) {
    if (value == null || value.trim().isEmpty) {
      return isArabic ? "مطلوب" : "Required";
    }

    final trimmedValue = value.trim();

    if (RegExp(r'\d{3}').hasMatch(trimmedValue)) {
      return isArabic
          ? "الأرقام المتتالية غير مسموحة"
          : "Continuous numbers are not allowed";
    }

    final pattern = allowSpaces ? r'^[A-Za-z\s\-\.,:]+$' : r'^[A-Za-z\-\.,:]+$';

    if (!RegExp(pattern).hasMatch(trimmedValue)) {
      return isArabic ? "يسمح بالأحرف فقط" : "Only letters are allowed";
    }

    return null;
  }

  /// ---------------- ALPHANUMERIC ----------------
  static String? validateAlphaNumericNoMoreThan3ContinuousNumbers(
    String? value, {
    bool allowSpaces = true,
  }) {
    if (value == null || value.trim().isEmpty) {
      return isArabic ? "مطلوب" : "Required";
    }

    final trimmedValue = value.trim();

    if (RegExp(r'\d{4,}').hasMatch(trimmedValue)) {
      return isArabic
          ? "لا يسمح بأكثر من 3 أرقام متتالية"
          : "More than 3 continuous numbers are not allowed";
    }

    final pattern = allowSpaces
        ? r'^[A-Za-z0-9\s\-\.,:]+$'
        : r'^[A-Za-z0-9\-\.,:]+$';

    if (!RegExp(pattern).hasMatch(trimmedValue)) {
      return isArabic
          ? "يسمح بالأحرف والأرقام فقط"
          : "Only letters and numbers are allowed";
    }

    return null;
  }

  /// ---------------- PHONE WITH COUNTRY ----------------
  static String? validatePhoneWithCountryCode(
    String? countryCode,
    String? phoneNumber,
  ) {
    print("${phoneNumber} $countryCode");
    if (countryCode == null || countryCode.isEmpty) {
      return isArabic ? "اختر رمز الدولة" : "Select country code";
    }

    if (phoneNumber == null || phoneNumber.trim().isEmpty) {
      return isArabic
          ? "رقم الهاتف لا يمكن أن يكون فارغًا"
          : "Phone number can't be blank";
    }

    final trimmedPhone = phoneNumber.trim();

    if (!RegExp(r'^[0-9]+$').hasMatch(trimmedPhone)) {
      return isArabic ? "يسمح بالأرقام فقط" : "Only numbers are allowed";
    }

    final Map<String, int> countryPhoneLength = {
      "+91": 10,
      "+966": 9,
      "+971": 9,
      "+974": 8,
      "+968": 8,
      "+965": 8,
      "+973": 8,
    };

    if (!countryPhoneLength.containsKey(countryCode)) {
      return isArabic ? "دولة غير مدعومة" : "Unsupported country";
    }

    int requiredLength = countryPhoneLength[countryCode]!;

    if (trimmedPhone.length != requiredLength) {
      return isArabic
          ? "يجب أن يكون رقم الهاتف $requiredLength أرقام"
          : "Phone number must be $requiredLength digits";
    }

    return null;
  }
}
