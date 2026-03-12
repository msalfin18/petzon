import 'package:petzon/utils/connectivity_check/connectivity_controller.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NetworkBanner extends StatelessWidget {
  const NetworkBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NetworkController>();

    return Obx(() {
      if (controller.isOnline) return const SizedBox.shrink();

      return SafeArea(
        child: Container(
          width: double.infinity,
          color: AppColors.errorColor,
          padding: const EdgeInsets.all(8),
          child: const Text(
            'No internet connection\nPlease check your connection',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    });
  }
}
