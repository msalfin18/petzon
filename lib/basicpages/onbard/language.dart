import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/basicpages/onbard/onboard.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/statemanagemnt/onboard_controller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/outlinedbutton.dart';

class Language extends StatelessWidget {
  Language({super.key});

  final LanguageController controller = Get.find<LanguageController>();
  final OnboardController onboardController = Get.find<OnboardController>();

  /// Country List
  final List<String> countryList = ["India", "UAE", "Saudi", "Oman", "Qatar"];

  /// Country Images
  final List<String> countryImgs = [
    'asset/countryimgs/india.png',
    'asset/countryimgs/uae.png',
    'asset/countryimgs/saudi.png',
    'asset/countryimgs/oman.png',
    'asset/countryimgs/qatar.png',
  ];

  final RxString selectedCountry = "".obs;


  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.large(context)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Select Language
              Text(
                'Select Language',
                style: AppFontStyle.xlargetextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),

              Text(
                'اختر اللغة',
                style: AppFontStyle.xlargetextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),

              SizedBox(height: AppPadding.huge(context)),

              /// English Button
              SizedBox(
                width: double.infinity,
                child: Obx(
                  () => GlobalOutlinedbutton(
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
              ),

              const SizedBox(height: 10),

              /// Arabic Button
              SizedBox(
                width: double.infinity,
                child: Obx(
                  () => GlobalOutlinedbutton(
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
              ),

              SizedBox(height: AppPadding.huge(context)),

              /// Select Country
              Text(
                'Select Country',
                style: AppFontStyle.xlargetextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),

              Text(
                'اختر الدولة',
                style: AppFontStyle.xlargetextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),

              SizedBox(height: AppPadding.medium(context)),

              /// Country Dropdown
              Obx(
                () => Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.secondaryColor),
                    borderRadius: AppCurves.small(context),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppPadding.small(context)),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        dropdownColor: AppColors.whiteColor,
                        value: selectedCountry.value.isEmpty
                            ? null
                            : selectedCountry.value,

                        icon: Icon(Icons.keyboard_arrow_down_outlined),

                        hint: Padding(
                          padding: EdgeInsets.only(
                            left: AppPadding.medium(context),
                          ),
                          child: Text(
                            "Select Country",
                            style: AppFontStyle.mediumtextstyle(
                              context,
                              AppColors.primaryColor,
                            ),
                          ),
                        ),

                        onChanged: (value) {
                          selectedCountry.value = value!;
                        },

                        items: List.generate(
                          countryList.length,
                          (index) => DropdownMenuItem(
                            value: countryList[index],
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: AppPadding.small(context),
                                horizontal: AppPadding.medium(context),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    countryImgs[index],
                                    height: AppSize.forty(context),
                                    width: AppSize.forty(context),
                                  ),
                                  SizedBox(width: AppPadding.ten(context)),
                                  Text(
                                    countryList[index],
                                    style: AppFontStyle.mediumtextstyle(
                                      context,
                                      AppColors.primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      /// Next Button
      floatingActionButton: Obx(() {
        bool languageSelected = controller.selectedLanguage.value.isNotEmpty;
        bool countrySelected = selectedCountry.value.isNotEmpty;

        return Padding(
          padding: EdgeInsets.only(
            bottom: AppPadding.huge(context),
            right: AppPadding.medium(context),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: (languageSelected && countrySelected)
                  ? AppColors.primaryColor
                  : Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: AppCurves.small(context),
              ),
            ),
            onPressed: (languageSelected && countrySelected)
                ? () {
                    onboardController.setviewlang(true);
                    GetStorage().write('language_selected', true);
                    GetStorage().write('country', selectedCountry.value);
                    Get.offAll(() => const OnboardPage());
                  }
                : null,
            child: Padding(
              padding: EdgeInsets.all(AppPadding.medium(context)),
              child: Text(
                controller.selectedLanguage.value == "arabic"
                    ? "التالي"
                    : "Next",
                style: AppFontStyle.mediumtextstyle(
                  context,
                  AppColors.whiteColor,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
