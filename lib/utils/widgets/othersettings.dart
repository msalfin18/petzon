import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_font_sizes.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';

class OtherSettings extends StatelessWidget {
  final String settingname;
  final AssetImage icon;

  OtherSettings({super.key, required this.settingname, required this.icon});

  final LanguageController languageController = Get.find<LanguageController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Padding(
                padding: EdgeInsets.symmetric(
                  // vertical: AppPadding.medium(context),
                  horizontal: AppPadding.small(context),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 8,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth:
                            constraints.maxWidth - 50, // leave space for arrow
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image(
                            image: icon,
                            width: AppIconSize.large(context),
                            height: AppIconSize.large(context),
                            fit: BoxFit.contain,
                          ),
                          SizedBox(width: AppPadding.large(context)),
                          Expanded(
                            child: Text(
                              settingname,
                              style: AppFontStyle.smalltextstyle(
                                context,
                                AppColors.primaryColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                              softWrap: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        // border: Border.all(color: secondaryColor),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        languageController.selectedLanguage.value == "arabic"
                            ? Icons.keyboard_arrow_left_sharp
                            : Icons.keyboard_arrow_right_sharp,
                        color: Color.fromARGB(255, 170, 170, 170),
                        size: AppIconSize.large(context),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        // Divider(color: secondaryColor),
      ],
    );
  }
}
