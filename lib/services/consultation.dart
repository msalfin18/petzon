import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/vetpms/controller/get/controller.dart';
import 'package:petzon/vetpms/model/get/consultation_detailed.dart';

class ConsultationService {
  final VetPMSController _controller = Get.find<VetPMSController>();

  Future<ConsultationDetailData?> fetchConsultationDetails(String fid, String encounterId, BuildContext context) async {
    final storage = GetStorage();
    ConsultationDetailedRequestModel requestModel = ConsultationDetailedRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "",
      fid: fid,
      encounterId: encounterId,
    );

    _showLoadingDialog(context);
    
    try {
      await _controller.vetpmsAPIfunction(requestModel, "getConsultationDetails");
      _closeLoadingDialog(context);
      
      if (_controller.consultationDetailedList.isNotEmpty) {
        return _controller.consultationDetailedList[0];
      }
      _showSnackBar(context, "No consultation details found");
      return null;
    } catch (e) {
      _closeLoadingDialog(context);
      _showSnackBar(context, "Error loading consultation details: $e");
      return null;
    }
  }

  void _showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
  }

  void _closeLoadingDialog(BuildContext context) {
    if (context.mounted) Navigator.pop(context);
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
}