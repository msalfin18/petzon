import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/vetpms/controller/get/controller.dart';
import 'package:petzon/vetpms/model/get/allvets.dart';
import 'package:petzon/vetpms/model/get/facility_details.dart';

class ClinicDetails extends StatefulWidget {
  final String fid;
  final FacilityData facility;

  const ClinicDetails({
    super.key, 
    required this.facility, 
    required this.fid
  });

  @override
  State<ClinicDetails> createState() => _ClinicDetailsState();
}

class _ClinicDetailsState extends State<ClinicDetails> {
  bool isExpanded = false;
  
  // ✅ Fix: Use Get.find() instead of Get.put() to avoid duplicate registration
  final LanguageController languageController = Get.find<LanguageController>();
  final VetPMSController vetpmscontroller = Get.find<VetPMSController>();
    late bool isArabic = languageController.selectedLanguage.value == "arabic";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchVets();
    });
  }

  void _fetchVets() {
    final storage = GetStorage();
    GetAllVetsRequestModel requestModel = GetAllVetsRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      fid: widget.fid,
      geo: storage.read('geo') ?? "",
      type: 'all',
      token: storage.read('token') ?? "",
    );

    vetpmscontroller.vetpmsAPIfunction(requestModel, "getAllVets");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Description Section
        const SizedBox(height: 8),
        Text(
          isArabic ? "الوصف" : "Description",
          style: AppFontStyle.xlargetextstyle(context, AppColors.primaryColor),
        ),
        
        const SizedBox(height: 8),
        
        Text(
          widget.facility.description.isNotEmpty
              ? widget.facility.description
              : isArabic ? "لا يوجد وصف" : "No Description",
          maxLines: isExpanded ? null : 4,
          overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
        ),
        
        // See More / See Less Button
        if (widget.facility.description.length > 100)
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                isExpanded ? (isArabic ? "عرض أقل" : "See less") : (isArabic ? "عرض المزيد" : "See more"),
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        
        const SizedBox(height: 16),
        
        // Our Team Section
        Text(
          isArabic ? "فريقنا" : "Our Team",
          style: AppFontStyle.xlargetextstyle(context, AppColors.primaryColor),
        ),
        
        const SizedBox(height: 10),
        
        // ✅ Fix: Handle vet list with proper layout and error states
        Obx(() {
          if (vetpmscontroller.isLoading.value) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(),
              ),
            );
          }
          
          if (vetpmscontroller.allVetsList.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  isArabic ? "لا يوجد أطباء" : "No veterinarians available",
                  style: AppFontStyle.mediumtextstyle(context, AppColors.greyColor),
                ),
              ),
            );
          }
          
          // ✅ Fix: Wrap in SingleChildScrollView for horizontal scrolling
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: vetpmscontroller.allVetsList.map((vetModel) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Column(
                    children: [
                      Container(
                        height: AppSize.ninety(context),
                        width: AppSize.ninety(context),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.whiteColor,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.greyColor.withOpacity(0.1),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                          image: DecorationImage(
                            image: NetworkImage(
                              vetModel.profilePicture?.isNotEmpty == true 
                                  ? vetModel.profilePicture! 
                                  : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR13R-1Wiya9MZJj9keeLLzM_ZJeQju7Bm5JQ&s",
                            ),
                            fit: BoxFit.cover,
                            onError: (exception, stackTrace) {
                              // Handle image load error
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: AppSize.medium(context),
                        child: Text(
                          vetModel.name ?? "Unknown",
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                        ),
                      ),
                      SizedBox(
                        width: AppSize.medium(context),
                        child: Text(
                          vetModel.designation ?? "",
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          );
        }),
        
        const SizedBox(height: 16),
      ],
    );
  }
}