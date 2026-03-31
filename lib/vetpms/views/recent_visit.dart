import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/widgets/button.dart';
import 'package:petzon/utils/widgets/globalcontainer.dart';
import 'package:petzon/vetpms/controller/get/controller.dart';
import 'package:petzon/vetpms/model/get/get_facilities.dart';
import 'package:petzon/vetpms/views/facilities_details.dart';

class RecentVisit extends StatefulWidget {
  const RecentVisit({super.key});

  @override
  State<RecentVisit> createState() => _RecentVisitState();
}

class _RecentVisitState extends State<RecentVisit> {
  final LanguageController languageController = Get.find<LanguageController>();
  final VetPMSController vetpmscontroller = Get.put(VetPMSController());
  late bool isarabic = languageController.selectedLanguage.value == "arabic";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchFacilities();
    });
  }

  void _fetchFacilities() {
    final storage = GetStorage();
    GetBasicFacilityRequestModel requestModel = GetBasicFacilityRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      token: storage.read('token') ?? "",
      geo:  storage.read('geo') ?? "", 
    );
    vetpmscontroller.vetpmsAPIfunction(requestModel, "getFacilities");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            isarabic ? 'زيارات سابقة' : 'Recent Visit',
            style: AppFontStyle.largetextstyle(
              context,
              AppColors.primaryColor,
            ),
          ),
        ),
        const SizedBox(height: 15),

        Expanded(
          child: Obx(() {
            // 🔄 Loading
            if (vetpmscontroller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            // ❌ Empty state
            if (vetpmscontroller.facilityList.isEmpty) {
              return const Center(
                child: Text('No facilities found'),
              );
            }

            // ✅ Data loaded
            return ListView.builder(
              itemCount: vetpmscontroller.facilityList.length,
              itemBuilder: (context, index) {
                FacilityModel facility =
                    vetpmscontroller.facilityList[index];

                return  
                        Padding(
                          padding:  EdgeInsets.symmetric(vertical: AppPadding.extraSmall(context)),
                          child: Globalcontainer(
                            isShadow: true,
                           height: 75,
                          bordercolor: Colors.transparent,
                          bgcolor: AppColors.whiteColor,
                                                      
                          BorderRadius: AppCurves.small(context),
                           child: Padding(
                             padding:  EdgeInsets.symmetric (horizontal: AppPadding.medium(context),vertical: AppPadding.small(context)),
                             child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                                     Text(
                                       facility.facilityName ?? 'No Name',
                                       style:  AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                                       overflow: TextOverflow.ellipsis,
                                       maxLines: 1,
                                     ),
                                     const SizedBox(height: 4),
                                     Text(
                                       facility.address ?? 'No Address',
                                       style:  AppFontStyle.smalltextstyle(context, AppColors.greyColor),
                                       overflow: TextOverflow.ellipsis,
                                       maxLines: 1,
                                     ),
                                   ],
                                 ),

                                  ElevatedButton(
                                    onPressed: (){
                                      Get.to(()=>FacilityDetails(fid: facility.fid.toString()));
                                    }, 
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.secondaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: AppCurves.small(context),
                                      ),
                                    ),
                                    child: Text(isarabic ? 'التقارير' : "Reports",style: AppFontStyle.smalltextstyle(context, AppColors.whiteColor),))
                               ],
                             ),
                           ),
                           
                                                      ),
                        );
              },
            );
          }),
        ),
      ],
    );
  }
}