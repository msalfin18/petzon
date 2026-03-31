import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/firebase/login.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/globalcontainer.dart';
import 'package:petzon/utils/widgets/othersettings.dart';
import 'package:petzon/utils/widgets/outlinedbutton.dart';

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final LanguageController languageController = Get.find<LanguageController>();

  String? token;
  String? mobile;
  String? cc;
  String? deviceId;
  int? userId;
  String? name;
  String? email;
  String? username;
  String? currency;
  String? rootDomain;
  int? newUser;
  String? fcmToken;
  String? geo;
  String? country;

  Future<void> readUserData() async {
    final storage = GetStorage();
    token = await storage.read('token');
    mobile = await storage.read('mobile');
    cc = await storage.read('cc');
    deviceId = await storage.read('device_id');
    userId = await storage.read('user_id');
    name = await storage.read('name');
    email = await storage.read('email');
    username = await storage.read('username');
    currency = await storage.read('currency');
    rootDomain = await storage.read('root_domain');
    newUser = await storage.read('new_user');
    fcmToken = await storage.read('fcm_token');
    geo = await storage.read('geo');
    country = await storage.read('country');
    setState(() {

      print(name);
    }); // Trigger rebuild after data is loaded
  }

  @override
  void initState() {
    super.initState();
    readUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isArabic = languageController.selectedLanguage.value == "arabic";

      return Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: SafeArea(
          top: true,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.whiteColor,
              centerTitle: true,
              title: Text(
                isArabic ? "الملف الشخصي" : "Profile",
                style: AppFontStyle.xlargetextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),
            ),
            body: Padding(
              padding: EdgeInsets.all(AppPadding.medium(context)),
              child: Column(
                children: [
                  /// PROFILE CARD
                  Globalcontainer(
                    isShadow: false,
                    height: AppSize.medium(context),
                    bordercolor: AppColors.secondaryColor,
                    BorderRadius: AppCurves.small(context),
                    bgcolor: AppColors.whiteColor,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppPadding.small(context),
                        horizontal: AppPadding.large(context),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: AppIconSize.huge(context),
                                backgroundImage: AssetImage(
                                  'asset/countryimgs/india.png',
                                ),
                              ),
                              SizedBox(width: AppPadding.medium(context)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    name ?? (isArabic ? "الاسم" : "Name"),
                                    style: AppFontStyle.largetextstyle(
                                      context,
                                      AppColors.primaryColor,
                                    ),
                                  ),
                                  Text(
                                    country ?? (isArabic ? "الدولة" : "Country"),
                                    style: AppFontStyle.smalltextstyle(
                                      context,
                                      AppColors.primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.edit,
                                size: AppIconSize.large(context),
                              ),
                              SizedBox(width: AppPadding.small(context)),
                              Text(
                                isArabic ? "تعديل" : "Edit",
                                style: AppFontStyle.mediumtextstyle(
                                  context,
                                  AppColors.secondaryColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: AppPadding.large(context)),

                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      isArabic ? "إعدادات الحساب" : "Account Settings",
                      style: AppFontStyle.mediumtextstyle(
                        context,
                        AppColors.primaryColor,
                      ),
                    ),
                  ),

                  SizedBox(height: AppPadding.small(context)),

                  /// ACCOUNT SETTINGS
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      color: AppColors.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppCurves.small(context),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppPadding.small(context),
                          horizontal: AppPadding.small(context),
                        ),
                        child: Column(
                          children: [
                            OtherSettings(
                              settingname: isArabic ? "الحساب" : "Account",
                              icon: AssetImage('asset/profile/person.png'),
                            ),
                            GestureDetector(
                              onTap: () => showLanguageBottomSheet(context),
                              child: OtherSettings(
                                settingname: isArabic ? "اللغة" : "Language",
                                icon: AssetImage('asset/profile/lang.png'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// BOOKINGS
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      color: AppColors.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppCurves.small(context),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppPadding.small(context),
                          horizontal: AppPadding.small(context),
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // Navigate to Appointments page
                                // Get.to(() => AppointmentsPage());
                              },
                              child: OtherSettings(
                                settingname: isArabic
                                    ? "المواعيد"
                                    : "Appointments",
                                icon: AssetImage('asset/profile/calender.png'),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Navigate to Orders page
                                // Get.to(() => OrdersPage());
                              },
                              child: OtherSettings(
                                settingname: isArabic ? "الطلبات" : "Orders",
                                icon: AssetImage('asset/profile/order.png'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// SUPPORT
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      color: AppColors.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppCurves.small(context),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppPadding.small(context),
                          horizontal: AppPadding.small(context),
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // Navigate to Support page
                              },
                              child: OtherSettings(
                                settingname: isArabic ? "الدعم" : "Support",
                                icon: AssetImage('asset/profile/support.png'),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Navigate to Notification settings
                              },
                              child: OtherSettings(
                                settingname: isArabic
                                    ? "الإشعارات"
                                    : "Notification",
                                icon: AssetImage('asset/profile/notifction.png'),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Navigate to Privacy page
                              },
                              child: OtherSettings(
                                settingname: isArabic ? "الخصوصية" : "Privacy",
                                icon: AssetImage(
                                  'asset/profile/privcypolicy.png',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: AppPadding.large(context)),

                  /// LOGOUT BUTTON
                  ElevatedButton(
                    onPressed: () {
                      showLogoutDialog(context, isArabic);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppCurves.small(context),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppPadding.ten(context),
                        horizontal: AppPadding.large(context),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ImageIcon(
                            AssetImage('asset/profile/logout.png'),
                            color: AppColors.whiteColor,
                            size: AppIconSize.large(context),
                          ),
                          SizedBox(width: AppPadding.medium(context)),
                          Text(
                            isArabic ? "تسجيل الخروج" : "Logout",
                            style: AppFontStyle.mediumtextstyle(
                              context,
                              AppColors.whiteColor,
                            ),
                          ),
                        ],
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

  void showLogoutDialog(BuildContext context, bool isArabic) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(borderRadius: AppCurves.small(context)),
          title: Text(
            isArabic ? "تسجيل الخروج" : "Logout",
            style: AppFontStyle.largetextstyle(context, AppColors.primaryColor),
          ),
          content: Text(
            isArabic
                ? "هل أنت متأكد أنك تريد تسجيل الخروج؟"
                : "Are you sure you want to logout?",
            style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide(color: AppColors.primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppCurves.small(context),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: AppPadding.ten(context),
                      horizontal: AppPadding.large(context),
                    ),
                    child: Text(
                      isArabic ? "إلغاء" : "Cancel",
                      style: AppFontStyle.smalltextstyle(
                        context,
                        AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppPadding.ten(context)),
                ElevatedButton(
                  onPressed: () async {
                    // Clear all user data from storage
                    final storage = GetStorage();
                    await storage.remove('token');
                    await storage.remove('user_id');
                    await storage.remove('name');
                    await storage.remove('email');
                    await storage.remove('username');
                    await storage.remove('mobile');
                    await storage.remove('country');
                    
                    // Navigate to login page
                    Get.offAll(() => LoginPage());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppCurves.small(context),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: AppPadding.ten(context),
                      horizontal: AppPadding.large(context),
                    ),
                    child: Text(
                      isArabic ? "تسجيل الخروج" : "Logout",
                      style: AppFontStyle.smalltextstyle(
                        context,
                        AppColors.whiteColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void showLanguageBottomSheet(BuildContext context) {
    final controller = Get.find<LanguageController>();

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(AppPadding.medium(context)),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        child: Obx(() {
          bool isArabic = controller.selectedLanguage.value == "arabic";

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// TITLE
              Text(
                isArabic ? 'اختر اللغة' : 'Select Language',
                style: AppFontStyle.xlargetextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),

              SizedBox(height: AppPadding.huge(context)),

              /// ENGLISH
              SizedBox(
                width: double.infinity,
                child: GlobalOutlinedbutton(
                  ontap: () {
                    controller.selectLanguage("english");
                  },
                  bgcolor: controller.selectedLanguage.value == "english"
                      ? AppColors.secondaryColor
                      : AppColors.whiteColor,
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'asset/imges/eng.png',
                        height: AppSize.forty(context),
                        width: AppSize.forty(context),
                      ),
                      SizedBox(width: AppPadding.ten(context)),
                      Text(
                        'English',
                        style: AppFontStyle.mediumtextstyle(
                          context,
                          controller.selectedLanguage.value == "english"
                              ? AppColors.whiteColor
                              : AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              /// ARABIC
              SizedBox(
                width: double.infinity,
                child: GlobalOutlinedbutton(
                  ontap: () {
                    controller.selectLanguage("arabic");
                  },
                  bgcolor: controller.selectedLanguage.value == "arabic"
                      ? AppColors.secondaryColor
                      : AppColors.whiteColor,
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'asset/imges/arabic.png',
                        height: AppSize.forty(context),
                        width: AppSize.forty(context),
                      ),
                      SizedBox(width: AppPadding.ten(context)),
                      Text(
                        'عربي',
                        style: AppFontStyle.mediumtextstyle(
                          context,
                          controller.selectedLanguage.value == "arabic"
                              ? AppColors.whiteColor
                              : AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: AppPadding.large(context)),

              /// CONFIRM BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    // Refresh the page to apply language change
                    Get.offAll(() => ProfilePage());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondaryColor,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: AppPadding.ten(context),
                    ),
                    child: Text(
                      isArabic ? "تأكيد" : "Confirm",
                      style: AppFontStyle.mediumtextstyle(
                        context,
                        AppColors.whiteColor,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
      isScrollControlled: true,
    );
  }



}

