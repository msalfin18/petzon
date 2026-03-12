import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/globalcontainer.dart';
import 'package:petzon/utils/widgets/othersettings.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final LanguageController languageController = Get.find<LanguageController>();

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
                                    isArabic ? "الاسم" : "Name",
                                    style: AppFontStyle.largetextstyle(
                                      context,
                                      AppColors.primaryColor,
                                    ),
                                  ),
                                  Text(
                                    isArabic ? "الدولة" : "Country",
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
                            OtherSettings(
                              settingname: isArabic ? "اللغة" : "Language",
                              icon: AssetImage('asset/profile/lang.png'),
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
                            OtherSettings(
                              settingname: isArabic
                                  ? "المواعيد"
                                  : "Appointments",
                              icon: AssetImage('asset/profile/calender.png'),
                            ),
                            OtherSettings(
                              settingname: isArabic ? "الطلبات" : "Orders",
                              icon: AssetImage('asset/profile/order.png'),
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
                            OtherSettings(
                              settingname: isArabic ? "الدعم" : "Support",
                              icon: AssetImage('asset/profile/support.png'),
                            ),
                            OtherSettings(
                              settingname: isArabic
                                  ? "الإشعارات"
                                  : "Notification",
                              icon: AssetImage('asset/profile/notifction.png'),
                            ),
                            OtherSettings(
                              settingname: isArabic ? "الخصوصية" : "Privacy",
                              icon: AssetImage(
                                'asset/profile/privcypolicy.png',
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
                  onPressed: () {},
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
}
