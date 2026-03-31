// import 'package:flutter/material.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_instance/src/extension_instance.dart';
// import 'package:get/get_rx/src/rx_types/rx_types.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';
// import 'package:petzon/utils/font_styles/fontstyle.dart';
// import 'package:petzon/utils/theme/app_colors.dart';
// import 'package:petzon/utils/theme/app_curves.dart';
// import 'package:petzon/utils/theme/app_padding.dart';
// import 'package:petzon/utils/theme/app_size.dart';



// class ServiceController extends GetxController {
//   var selectedService = ''.obs;

//   void selectService(String service) {
//     selectedService.value = service;
//   }
// }

// class SelectService {
//   void showServiceDialog(BuildContext context, ServiceController controller) {
//     // Remove this line: final controller = Get.put(ServiceController());
//     // Use the passed controller instead

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: AppColors.whiteColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: AppCurves.small(context),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             vertical: AppPadding.huge(context),
//             horizontal: AppPadding.large(context),
//           ),
//           content: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               /// 🔹 Clinical
//               GestureDetector(
//                 onTap: () {
                
                
//                   controller.selectService("clinical");
//                   print(controller.selectedService.value);
//                   Navigator.pop(context);
//                 },
//                 child: Obx(() => Container(
//                       decoration: BoxDecoration(
//                         color: Color(0xffF6F6F6),
//                         border: Border.all(
//                           color: controller.selectedService.value == "clinical"
//                               ? AppColors.primaryColor
//                               : AppColors.primaryColor.withOpacity(0.1),
//                         ),
//                         borderRadius: AppCurves.small(context),
//                       ),
//                       child: Padding(
//                         padding: EdgeInsets.all(AppPadding.medium(context)),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Container(
//                               height: AppSize.medium(context),
//                               width: AppSize.medium(context),
//                               padding: EdgeInsets.all(AppPadding.large(context)),
//                               decoration: BoxDecoration(
//                                 borderRadius: AppCurves.small(context),
//                                 image: const DecorationImage(
//                                   image: AssetImage("asset/services/clinical.png"),
//                                   fit: BoxFit.contain,
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               "Clinical",
//                               style: AppFontStyle.mediumtextstyle(
//                                   context, AppColors.primaryColor),
//                             ),
//                           ],
//                         ),
//                       ),
//                     )),
//               ),

//               SizedBox(width: AppPadding.small(context)),

//               /// 🔹 Grooming
//               GestureDetector(
//                 onTap: () {
//                   controller.selectService("grooming");
//                   Navigator.pop(context);
//                 },
//                 child: Obx(() => Container(
//                       decoration: BoxDecoration(
//                         color: Color(0xffF6F6F6),
//                         border: Border.all(
//                           color: controller.selectedService.value == "grooming"
//                               ? AppColors.primaryColor
//                               : AppColors.primaryColor.withOpacity(0.1),
//                         ),
//                         borderRadius: AppCurves.small(context),
//                       ),
//                       child: Padding(
//                         padding: EdgeInsets.all(AppPadding.medium(context)),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Container(
//                               height: AppSize.medium(context),
//                               width: AppSize.medium(context),
//                               decoration: BoxDecoration(
//                                 borderRadius: AppCurves.small(context),
//                                 image: const DecorationImage(
//                                   image: AssetImage("asset/services/grooming.png"),
//                                   fit: BoxFit.contain,
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               "Grooming",
//                               style: AppFontStyle.mediumtextstyle(
//                                   context, AppColors.primaryColor),
//                             ),
//                           ],
//                         ),
//                       ),
//                     )),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }


// }