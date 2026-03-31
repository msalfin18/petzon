import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/utils/download/downloadfile.dart';
import 'package:petzon/utils/snackbar/snack.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/button.dart';
import 'package:petzon/utils/widgets/detailedcontainer.dart';
import 'package:petzon/utils/widgets/globalcontainer.dart';
import 'package:petzon/vetpms/controller/get/controller.dart';
import 'package:petzon/vetpms/model/get/allvets.dart';
import 'package:petzon/vetpms/model/get/consultation_detailed.dart' hide FormData;
import 'package:petzon/vetpms/model/get/facility_details.dart';
import 'package:petzon/vetpms/model/get/get_consultation.dart';
import 'package:petzon/vetpms/views/clinic_details.dart';
import 'package:petzon/vetpms/views/confirm_appointment.dart';
import 'package:petzon/vetpms/views/mybooking_clinic.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';

class FacilityDetails extends StatefulWidget {
  final String fid;
  const FacilityDetails({super.key, required this.fid});

  @override
  State<FacilityDetails> createState() => _FacilityDetailsState();
}

class _FacilityDetailsState extends State<FacilityDetails> {
  final LanguageController languageController = Get.find<LanguageController>();
  final VetPMSController vetpmscontroller = Get.find<VetPMSController>();
  final PdfDownloadController downloadController = Get.put(PdfDownloadController());
  late bool isarabic = languageController.selectedLanguage.value == "arabic";

  String vetType = 'all';
  String selectedVetId = '';
  String selectedVetname = '';
  String selectedVetdesignation = '';
  String selectedVetprofilePicUrl = '';
  String selectedVetbio = '';
  String selectedVetlicenceNo = '';
  String selectedVetqualification = '';
  String selectedVetprofilePictureUrl = '';
  bool ismybookingselected = false;

  @override
  void initState() {
    super.initState();
    if (!Get.isRegistered<PdfDownloadController>()) {
      Get.put(PdfDownloadController());
    }
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeData();
    });
  }

  void _fetchVets() async {
    print(vetType);
    final storage = GetStorage();
    GetAllVetsRequestModel requestModel = GetAllVetsRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      fid: widget.fid,
      geo: storage.read('geo') ?? "",
      type: vetType,
      token: storage.read('token') ?? "",
    );

    await vetpmscontroller.vetpmsAPIfunction(requestModel, "getAllVets");
    showAllVetsDialog(context, vetpmscontroller.allVetsList);
  }

  @override
  void dispose() {
    vetpmscontroller.clearConsultationData();
    super.dispose();
  }

  Future<void> _fetchConsultationData(String encounterId, {bool showForms = false}) async {
    final storage = GetStorage();
    ConsultationDetailedRequestModel requestModel = ConsultationDetailedRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "", 
      fid: widget.fid,
      encounterId: encounterId,
    );
    
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );
    }
    
    try {
      await vetpmscontroller.vetpmsAPIfunction(requestModel, "getConsultationDetails");
      
      if (context.mounted) {
        Navigator.pop(context);
      }
      
      if (vetpmscontroller.consultationDetailedList.isNotEmpty) {
        if (showForms) {
          showFormsDialog(context, vetpmscontroller.consultationDetailedList[0]);
        } else {
          showConsultationDialog(context, vetpmscontroller.consultationDetailedList[0]);
        }
      } else {
        Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا توجد بيانات استشارية" : "No consultation details found");
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
      }
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا توجد بيانات استشارية" : "No consultation details found");
    }
  }

  Future<void> _fetchrecordsData(String encounterId) async {
    final storage = GetStorage();
    ConsultationDetailedRequestModel requestModel = ConsultationDetailedRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "", 
      fid: widget.fid,
      encounterId: encounterId,
    );
    
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );
    }
    
    try {
      await vetpmscontroller.vetpmsAPIfunction(requestModel, "getConsultationDetails");
      
      if (context.mounted) {
        Navigator.pop(context);
      }
      
      if (vetpmscontroller.consultationDetailedList.isNotEmpty) {
        showRecordsDialog(context, vetpmscontroller.consultationDetailedList[0]);
      } else {
        Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا توجد بيانات استشارية" : "No consultation details found");
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
      }
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", e.toString());
    }
  }

  Future<void> _initializeData() async {
    await Future.wait([
      _fetchFacilities(),
      _fetchConsultation(),
    ]);
  }

  // FIXED: Working hours display with proper formatting
  String getTodayWorkingHour(WorkingHours? workingHours) {
    if (workingHours == null) {
      return isarabic ? "مغلق" : "Closed";
    }

    final now = DateTime.now();
    String? start;
    String? end;

    switch (now.weekday) {
      case DateTime.monday:
        start = workingHours.monStart;
        end = workingHours.monEnd;
        break;
      case DateTime.tuesday:
        start = workingHours.tueStart;
        end = workingHours.tueEnd;
        break;
      case DateTime.wednesday:
        start = workingHours.wedStart;
        end = workingHours.wedEnd;
        break;
      case DateTime.thursday:
        start = workingHours.thuStart;
        end = workingHours.thuEnd;
        break;
      case DateTime.friday:
        start = workingHours.friStart;
        end = workingHours.friEnd;
        break;
      case DateTime.saturday:
        start = workingHours.satStart;
        end = workingHours.satEnd;
        break;
      case DateTime.sunday:
        start = workingHours.sunStart;
        end = workingHours.sunEnd;
        break;
    }

    // Check if closed
    if (start == null || end == null || start.isEmpty || end.isEmpty) {
      return isarabic ? "مغلق" : "Closed";
    }
    
    // Check if both are zero (closed)
    if (start == "0.00" && end == "0.00") {
      return isarabic ? "مغلق" : "Closed";
    }
    
    // Check for 24-hour service
    if ((start == "0.00" && end == "24.00") || (start == "24.00" && end == "0.00")) {
      return isarabic ? "مفتوح 24 ساعة" : "Open 24 Hours";
    }
    
    // Format and return working hours
    String formattedStart = formatTime(start);
    String formattedEnd = formatTime(end);
    
    return "$formattedStart - $formattedEnd";
  }
  
  // FIXED: Better time formatting
  String formatTime(String time) {
    if (time.isEmpty || time == "0.00") return "Closed";
    
    double t = double.tryParse(time) ?? 0;
    
    int hour = t.floor();
    int minute = ((t - hour) * 60).round();
    
    // Handle 24.00 as midnight (12:00 AM)
    if (hour == 24) {
      hour = 0;
    }
    
    String period = hour >= 12 ? "PM" : "AM";
    
    int displayHour = hour % 12;
    if (displayHour == 0) displayHour = 12;
    
    if (minute == 0) {
      return "$displayHour $period";
    } else {
      return "$displayHour:${minute.toString().padLeft(2, '0')} $period";
    }
  }
  
  // URL Launcher Functions
  Future<void> _makePhoneCall(String phoneNumber) async {
    if (phoneNumber.isEmpty) {
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "رقم الهاتف غير متاح" : "Phone number not available");
      return;
    }
    
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    
    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا يمكن فتح تطبيق الهاتف" : "Could not launch phone dialer");
      }
    } catch (e) {
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", e.toString());
    }
  }
  
  Future<void> _sendEmail(String email) async {
    if (email.isEmpty) {
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "البريد الإلكتروني غير متاح" : "Email address not available");
      return;
    }
    
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    
    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا يمكن فتح تطبيق البريد الإلكتروني" : "Could not launch email app");
      }
    } catch (e) {
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", e.toString());
    }
  }
  
  Future<void> _sendSMS(String phoneNumber) async {
    if (phoneNumber.isEmpty) {
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "رقم الهاتف غير متاح" : "Phone number not available");
      return;
    }
    
    final Uri smsUri = Uri(
      scheme: 'sms',
      path: phoneNumber,
    );
    
    try {
      if (await canLaunchUrl(smsUri)) {
        await launchUrl(smsUri);
      } else {
        Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا يمكن فتح تطبيق الرسائل" : "Could not launch SMS app");
      }
    } catch (e) {
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", e.toString());
    }
  }
  
  Future<void> _openMap(String address, String city, String state) async {
    String query = "$address $city $state";
    final Uri googleMapUri = Uri.parse("https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}");
    
    try {
      if (await canLaunchUrl(googleMapUri)) {
        await launchUrl(googleMapUri, mode: LaunchMode.externalApplication);
      } else {
        Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا يمكن فتح الخرائط" : "Could not open maps");
      }
    } catch (e) {
      Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", e.toString());
    }
  }
  
  void _showSnackBar(String message) {
    Snack().showFailedSnackbar(isarabic ? "تنبيه" : "Notice", message);
  }
  
  void _showContactOptions(FacilityData facility) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.phone, color: AppColors.primaryColor),
                      title: Text(isarabic ? "اتصل" : "Call", style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor)),
                      subtitle: Text(facility.phone ?? "Not available"),
                      onTap: () {
                        Navigator.pop(context);
                        _makePhoneCall(facility.phone ?? "");
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _fetchFacilities() async {
    final storage = GetStorage();
    GetFacilityDetailedRequestModel requestModel = GetFacilityDetailedRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "", 
      fid: widget.fid,
    );
    await vetpmscontroller.vetpmsAPIfunction(requestModel, "getFacilityDetails");
  }

  Future<void> _fetchConsultation() async {
    final storage = GetStorage();
    GetConsultationRequestModel consultationRequestModel = GetConsultationRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "", 
      fid: widget.fid,
    );
    await vetpmscontroller.vetpmsAPIfunction(consultationRequestModel, "getConsultation");
  }

  // Records Dialog
  void showRecordsDialog(BuildContext context, ConsultationDetailData data) {
    final controller = Get.find<PdfDownloadController>();
    
    final List<Map<String, String>> availableRecords = [];
    
    if (data.labReportLink != null && data.labReportLink!.isNotEmpty) {
      availableRecords.add({
        'name': 'Lab Report',
        'link': data.labReportLink!,
        'type': 'lab_report',
      });
    }
    
    if (data.prescriptionLink != null && data.prescriptionLink!.isNotEmpty) {
      availableRecords.add({
        'name': 'Prescription',
        'link': data.prescriptionLink!,
        'type': 'prescription',
      });
    }
    
    if (data.caseSummaryLink != null && data.caseSummaryLink!.isNotEmpty) {
      availableRecords.add({
        'name': 'Case Summary',
        'link': data.caseSummaryLink!,
        'type': 'case_summary',
      });
    }
    
    if (availableRecords.isEmpty) {
      _showSnackBar("No records available");
      return;
    }
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            isarabic ? "السجلات الطبية" : "Medical Records",
            style: AppFontStyle.largetextstyle(context, AppColors.primaryColor),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.5,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: availableRecords.length,
                itemBuilder: (context, index) {
                  final record = availableRecords[index];
                  final recordName = record['name']!;
                  final recordLink = record['link']!;
                  final recordType = record['type']!;
                  
                  int recordIndex;
                  switch (recordType) {
                    case 'lab_report':
                      recordIndex = -3;
                      break;
                    case 'prescription':
                      recordIndex = -4;
                      break;
                    case 'case_summary':
                      recordIndex = -5;
                      break;
                    default:
                      recordIndex = -10 - index;
                  }
                  
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        _getRecordIcon(recordType),
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                      title: Text(
                        recordName,
                        style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                      ),
                      trailing: Obx(() {
                        if (controller.downloadingIndex.value == recordIndex) {
                          return SizedBox(
                            width: 100,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                LinearProgressIndicator(
                                  value: controller.progress.value / 100,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${controller.progress.value.toStringAsFixed(0)}%",
                                      style: const TextStyle(fontSize: 10),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.close, size: 16),
                                      onPressed: () {
                                        controller.cancelDownload();
                                      },
                                      constraints: const BoxConstraints(),
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        } else {
                          return IconButton(
                            icon: Icon(
                              Icons.download,
                              color: AppColors.primaryColor,
                            ),
                            onPressed: () {
                              controller.downloadPdf(
                                recordLink,
                                "${recordType}_${DateTime.now().millisecondsSinceEpoch}",
                                recordIndex,
                              );
                              controller.downloadingIndex.listen((value) {
                                if (value == recordIndex) {
                                  Get.back();
                                }
                              });
                            },
                            tooltip: isarabic ? "تحميل $recordName" : "Download $recordName",
                          );
                        }
                      }),
                      onTap: () {
                        controller.downloadPdf(
                          recordLink,
                          "${recordType}_${DateTime.now().millisecondsSinceEpoch}",
                          recordIndex,
                        );
                        controller.downloadingIndex.listen((value) {
                          if (value == recordIndex) {
                            Get.back();
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              child: Text(
                isarabic ? "إغلاق" : "Close",
                style: TextStyle(color: AppColors.secondaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  IconData _getRecordIcon(String recordType) {
    switch (recordType) {
      case 'lab_report':
        return Icons.science;
      case 'prescription':
        return Icons.medical_services;
      case 'case_summary':
        return Icons.description;
      default:
        return Icons.file_download;
    }
  }

  void showFormsDialog(BuildContext context, ConsultationDetailData data) {
    final controller = Get.put(PdfDownloadController());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            isarabic ? "النماذج" : "Forms",
            style: AppFontStyle.xlargetextstyle(context, AppColors.primaryColor),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.5,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: data.forms.length,
                itemBuilder: (context, index) {
                  final form = data.forms[index];

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      form.formName,
                      overflow: TextOverflow.ellipsis,
                      style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                    ),
                    trailing: Obx(() {
                      if (controller.downloadingIndex.value == index) {
                        return SizedBox(
                          width: 100,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              LinearProgressIndicator(
                                value: controller.progress.value / 100,
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "${controller.progress.value.toStringAsFixed(0)}%",
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close, size: 16),
                                    onPressed: () {
                                      controller.cancelDownload();
                                    },
                                    constraints: const BoxConstraints(),
                                    padding: EdgeInsets.zero,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      } else {
                        return GlobalButton(
                          text: isarabic ? "تحميل" : "Download",
                          context: context,
                          width: AppSize.mediumlarge(context),
                          height: AppSize.forty(context),
                          style: AppFontStyle.smalltextstyle(context, AppColors.whiteColor),
                          ontap: () {
                            controller.downloadPdf(
                              form.formLink,
                              form.formName,
                              index,
                            );
                            controller.downloadingIndex.listen((value) {
                              if (value == index) {
                                Get.back();
                              }
                            });
                          },
                        );
                      }
                    }),
                  );
                },
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              child: Text(
                isarabic ? "إغلاق" : "Close",
                style: TextStyle(color: AppColors.secondaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  void showConsultationDialog(BuildContext context, ConsultationDetailData data) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          titlePadding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.9,
            minWidth: MediaQuery.of(context).size.width * 0.85,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text(
            data.patientName,
            style: AppFontStyle.xxlargetextstyle(context, AppColors.primaryColor),
          ),
          content: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSectionTitle(context, isarabic ? "معلومات المريض" : "Patient Information"),
                _buildRowIfNotEmpty(isarabic ? "معرف الحالة" : "Encounter ID", data.encounterId),
                _buildRowIfNotEmpty(isarabic ? "معرف الموعد" : "Appointment ID", data.appointmentId),
                _buildRowIfNotEmpty(isarabic ? "معرف المريض" : "Patient ID", data.patientId),
                _buildRowIfNotEmpty(isarabic ? "رقم السجل الطبي" : "Medical Record No", data.medicalRecordNo),
                
                SizedBox(height: AppPadding.ten(context)),
                
                _buildSectionTitle(context, isarabic ? "معلومات الطبيب" : "Doctor Information"),
                _buildRowIfNotEmpty(isarabic ? "اسم الطبيب" : "Doctor Name", data.vetName),
                
                SizedBox(height: AppPadding.ten(context)),
                
                _buildSectionTitle(context, isarabic ? "تفاصيل الموعد" : "Appointment Details"),
                _buildFormattedDateRow(isarabic ? "التاريخ" : "Date", data.date),
                _buildRowIfNotEmpty(isarabic ? "اليوم" : "Day", data.day),
                _buildRowIfNotEmpty(isarabic ? "النوع" : "Type", data.type),
                
                SizedBox(height: AppPadding.ten(context)),
                
                _buildSectionTitle(context, isarabic ? "السجلات الطبية" : "Medical Records"),
                _buildRowIfNotEmpty(isarabic ? "رقم السجل الطبي" : "Medical Record No", data.medicalRecordNo),
                
                SizedBox(height: AppPadding.ten(context)),
                
                data.invoiceStatus != "0" ? _buildSectionTitle(context, isarabic ? "معلومات الفاتورة" : "Invoice Information") : const SizedBox(),
                data.invoiceStatus != "0" ? _buildRowIfNotEmpty(isarabic ? "حالة الفاتورة" : "Invoice Status", data.invoiceStatus) : const SizedBox(),
                data.invoiceStatus != "0" ? _buildRowIfNotEmpty(isarabic ? "رقم الفاتورة" : "Invoice Number", data.invoiceNumber) : const SizedBox(),
                data.invoiceStatus != "0" ? _buildFormattedDateRow(isarabic ? "تاريخ الفاتورة" : "Invoice Date", data.invoiceDate) : const SizedBox(),
                data.invoiceStatus != "0" ? _buildRowIfNotEmpty(isarabic ? "حالة الدفع" : "Payment Status", data.paymentStatus) : const SizedBox(),
                
                SizedBox(height: AppPadding.ten(context)),
                
                if (_isValidDate(data.dischargeDate))
                  _buildFormattedDateRow(isarabic ? "تاريخ الخروج" : "Discharge Date", data.dischargeDate),
                
                if (_isValidDailyRecord(data.dailyPatientRecord))
                  _buildDailyRecordButton(context, data.dailyPatientRecord),
                
                if (_isValidUrl(data.invoiceLink))
                  _buildInvoiceLinkButton(context, data.invoiceLink!),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              child: Text(
                isarabic ? "إغلاق" : "Close",
                style: TextStyle(color: AppColors.secondaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Text(
        title,
        style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor).copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  bool _isValidValue(String? value) {
    if (value == null || value.isEmpty) return false;
    if (value == "0" || value == "0.00") return false;
    if (value == "0000-00-00" || value == "0000-00-00 00:00:00") return false;
    if (value.toLowerCase() == "null") return false;
    return true;
  }

  bool _isValidDate(String? dateString) {
    if (!_isValidValue(dateString)) return false;
    
    try {
      DateTime parsedDate = DateTime.parse(dateString!);
      return parsedDate.year > 2000;
    } catch (e) {
      return false;
    }
  }

  bool _isValidDailyRecord(String? record) {
    if (!_isValidValue(record)) return false;
    return record!.contains('http') || record.contains('.pdf') || record.contains('/');
  }

  bool _isValidUrl(String? url) {
    if (!_isValidValue(url)) return false;
    return url!.startsWith('http') || url.startsWith('https');
  }

  String _formatDateTime(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString);
      String formattedDate = DateFormat('dd MMM yyyy').format(dateTime);
      String formattedTime = DateFormat('h:mm a').format(dateTime);
      return "$formattedDate, $formattedTime";
    } catch (e) {
      try {
        if (dateTimeString.contains(' ')) {
          String datePart = dateTimeString.split(' ')[0];
          DateTime date = DateTime.parse(datePart);
          return DateFormat('dd MMM yyyy').format(date);
        }
      } catch (_) {}
      return dateTimeString;
    }
  }

  Widget _buildRowIfNotEmpty(String title, String? value) {
    if (!_isValidValue(value)) {
      return const SizedBox.shrink();
    }
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title: ",
              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor)
            ),
            TextSpan(
              text: value!,
              style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor)
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormattedDateRow(String title, String? dateString) {
    if (!_isValidDate(dateString)) {
      return const SizedBox.shrink();
    }
    
    String formattedDate = _formatDateTime(dateString!);
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title: ",
              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor)
            ),
            TextSpan(
              text: formattedDate,
              style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor)
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyRecordButton(BuildContext context, String recordUrl) {
    final controller = Get.find<PdfDownloadController>();
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Obx(() {
        if (controller.downloadingIndex.value == -2) {
          return Column(
            children: [
              LinearProgressIndicator(
                value: controller.progress.value / 100,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${controller.progress.value.toStringAsFixed(0)}%",
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.close, size: 16),
                    onPressed: () {
                      controller.cancelDownload();
                    },
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            ],
          );
        } else {
          return ElevatedButton.icon(
            onPressed: () {
              controller.downloadPdf(
                recordUrl,
                "daily_record",
                -2,
              );
              controller.downloadingIndex.listen((value) {
                if (value == -2) {
                  Get.back();
                }
              });
            },
            icon: const Icon(Icons.download, size: 18),
            label: Text(
              isarabic ? "تحميل السجل اليومي" : "Download Daily Record",
              style: AppFontStyle.smalltextstyle(context, Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          );
        }
      }),
    );
  }

  Widget _buildInvoiceLinkButton(BuildContext context, String invoiceUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ElevatedButton.icon(
        onPressed: () async {
          final uri = Uri.parse(invoiceUrl);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          } else {
            Snack().showFailedSnackbar(isarabic ? "خطأ" : "Error", isarabic ? "لا يمكن فتح رابط الفاتورة" : "Could not open invoice link");
          }
        },
        icon: const Icon(Icons.receipt, size: 18),
        label: Text(
          isarabic ? "عرض الفاتورة" : "View Invoice",
          style: AppFontStyle.smalltextstyle(context, Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  bool isdetailedselected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Obx(() {
                if (vetpmscontroller.isFacilityLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
        
                if (vetpmscontroller.facilityDetailedList.isEmpty) {
                  return Center(
                    child: Text(isarabic ? "لا يوجد بيانات" : "No Facility Data found"),
                  );
                }
                
                return ListView.builder(
                  itemCount: vetpmscontroller.facilityDetailedList.length,
                  itemBuilder: (context, index) {
                    FacilityData facility = vetpmscontroller.facilityDetailedList[index];
        
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: AppPadding.extraSmall(context)),
                      child: Column(
                        children: [
                          facility.logo != null && facility.logo!.isNotEmpty
                            ? Image.network(
                                facility.logo!,
                                height: AppSize.extraLarge(context),
                                fit: BoxFit.fitWidth,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(Icons.image_not_supported);
                                },
                              )
                            : Icon(Icons.image),
                          
                          Text(facility.facilityName, 
                            textAlign: TextAlign.center,
                            style: AppFontStyle.xxlargetextstyle(context, AppColors.primaryColor),
                          ),
                          
                          Text("Registration Number: " + (facility.regNo ?? ""), 
                            textAlign: TextAlign.center,
                            style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
                          ),
                          
                          GestureDetector(
                            onTap: () => _openMap(facility.address ?? "", facility.city ?? "", facility.state ?? ""),
                            child: Text(
                              "${facility.address} ${facility.city} ${facility.state}",
                              textAlign: TextAlign.center,
                              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
                              softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          
                          SizedBox(height: AppPadding.small(context)),
                          
                          // FIXED: Working hours display container
                          Container(
                            padding: EdgeInsets.all(AppPadding.small(context)),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.greyColor.withOpacity(0.3)),
                              borderRadius: AppCurves.small(context),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  "${isarabic ? "اليوم" : "Today"} : ${getTodayWorkingHour(facility.workingHours)}",
                                  style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
                                ),
                                // Optional: Show full working hours for transparency
                                // SizedBox(height: AppPadding.extraSmall(context)),
                                // Text(
                                //   isarabic ? "ساعات العمل" : "Working Hours",
                                //   style: AppFontStyle.xsmalltextstyle(context, AppColors.greyColor),
                                // ),
                              ],
                            ),
                          ),
                          
                          SizedBox(height: AppPadding.medium(context)),
                          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  _showContactOptions(facility);
                                },
                                child: DetailedContainer(
                                  isShadow: true,
                                  bordercolor: Colors.transparent,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context), vertical: AppPadding.small(context)),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "asset/detailedicons/phn.png",
                                              height: AppSize.extraSmall(context),
                                              width: AppSize.extraSmall(context),
                                            ),
                                            Text(isarabic ? "اتصل" : "Contact", style: AppFontStyle.xsmalltextstyle(context, AppColors.primaryColor)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              
                              GestureDetector(
                                onTap: () {
                                  _sendSMS(facility.phone ?? "");
                                },
                                child: DetailedContainer(
                                  isShadow: true,
                                  bordercolor: Colors.transparent,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context), vertical: AppPadding.small(context)),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "asset/detailedicons/icons8-message-100 (3) 1.png",
                                              height: AppSize.extraSmall(context),
                                              width: AppSize.extraSmall(context),
                                            ),
                                            Text(isarabic ? "رسالة" : "Message", style: AppFontStyle.xsmalltextstyle(context, AppColors.primaryColor)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              
                              GestureDetector(
                                onTap: () {
                                  _sendEmail(facility.email ?? "");
                                },
                                child: DetailedContainer(
                                  isShadow: true,
                                  bordercolor: Colors.transparent,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context), vertical: AppPadding.small(context)),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "asset/detailedicons/icons8-email-100 (1) 1.png",
                                              height: AppSize.extraSmall(context),
                                              width: AppSize.extraSmall(context),
                                            ),
                                            Text(isarabic ? "بريد" : "Email", style: AppFontStyle.xsmalltextstyle(context, AppColors.primaryColor)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isdetailedselected = !isdetailedselected;
                                  });
                                },
                                child: DetailedContainer(
                                  isShadow: true,
                                  bordercolor: Colors.transparent,
                                  bgcolor: isdetailedselected ? AppColors.primaryColor : AppColors.whiteColor,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context), vertical: AppPadding.small(context)),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Align(
                                          alignment: Alignment.center,
                                          child: Text(isarabic ? "تفاصيل" : "Details", 
                                            textAlign: TextAlign.center,
                                            style: AppFontStyle.smalltextstyle(context, isdetailedselected ? AppColors.whiteColor : AppColors.primaryColor),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: AppPadding.medium(context)),

                          if (isdetailedselected == true) 
                            ClinicDetails(
                              facility: facility, 
                              fid: widget.fid,
                            ),

                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: AppPadding.extraSmall(context)),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  ismybookingselected = !ismybookingselected;
                                });
                              },
                              child: Globalcontainer(
                                isShadow: true,
                                bordercolor: Colors.transparent,
                                bgcolor: ismybookingselected ? AppColors.primaryColor : AppColors.whiteColor,
                                BorderRadius: AppCurves.small(context),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context), vertical: AppPadding.small(context)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Align(
                                        alignment: Alignment.center,
                                        child: Text(isarabic ? "حجوزاتي" : "My Bookings", 
                                          textAlign: TextAlign.center,
                                          style: AppFontStyle.smalltextstyle(context, ismybookingselected ? AppColors.whiteColor : AppColors.primaryColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: AppPadding.small(context)),

                          if (ismybookingselected == true) 
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: AppPadding.small(context)),
                              child: MyBookingsClinic(fid: widget.fid,),
                            ),

                          if (ismybookingselected == true)
                            Divider(
                              color: AppColors.primaryColor,
                              thickness: 1,
                            ),

                          SizedBox(height: AppPadding.medium(context)),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(isarabic ? 'التقارير' : "Reports", 
                              style: AppFontStyle.xlargetextstyle(context, AppColors.primaryColor),
                            ),
                          ),
                          
                          SizedBox(height: AppPadding.small(context)),
        
                          // Consultation List Section
                          Obx(() {
                            if (vetpmscontroller.isConsultationLoading.value && 
                                vetpmscontroller.consultationList.isEmpty) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            
                            if (vetpmscontroller.consultationList.isEmpty) {
                              return Center(
                                child: Padding(
                                  padding: EdgeInsets.all(AppPadding.large(context)),
                                  child: Text(
                                    isarabic ? "لا توجد بيانات استشارية" : "No Consultation Data",
                                    style: AppFontStyle.mediumtextstyle(
                                      context,
                                      AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                              );
                            }
                            
                            return ListView.builder(
                              shrinkWrap: true,
                              physics: const BouncingScrollPhysics(),
                              itemCount: vetpmscontroller.consultationList.length,
                              itemBuilder: (context, index) {
                                final consultation = vetpmscontroller.consultationList[index];
                                final rawDate = consultation.date;
        
                                DateTime parsedDate;
                                try {
                                  parsedDate = DateTime.parse(rawDate);
                                } catch (e) {
                                  try {
                                    List<String> parts = rawDate.split('-');
                                    if (parts.length == 3 && parts[0].length == 2) {
                                      parsedDate = DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
                                    } else {
                                      parsedDate = DateTime.now();
                                    }
                                  } catch (_) {
                                    parsedDate = DateTime.now();
                                  }
                                }
        
                                String day = DateFormat('dd').format(parsedDate);
                                String month = DateFormat('MMM').format(parsedDate);
                                String year = DateFormat('yyyy').format(parsedDate);
                                String weekday = DateFormat('EEE').format(parsedDate);
                                
                                return Padding(
                                  padding: EdgeInsets.only(bottom: AppPadding.small(context)),
                                  child: Globalcontainer(
                                    height: AppSize.mediumlarge(context),
                                    isShadow: true,
                                    bordercolor: AppColors.secondaryColor,
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: AppPadding.small(context), vertical: AppPadding.small(context)),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                height: AppSize.sixtyfive(context),
                                                width: AppSize.sixtyfive(context),
                                                decoration: BoxDecoration(
                                                  color: AppColors.greyColor.withOpacity(0.1),
                                                  borderRadius: AppCurves.small(context),
                                                  border: Border.all(color: AppColors.greyColor.withOpacity(0.5))
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: AppPadding.small(context)),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        day,
                                                        style: AppFontStyle.mediumtextstyle(
                                                          context,
                                                          AppColors.primaryColor,
                                                        ),
                                                      ),
                                                      Text(
                                                        weekday,
                                                        style: AppFontStyle.smalltextstyle(
                                                          context,
                                                          AppColors.primaryColor,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: AppSize.xxxSmall(context)),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Text(
                                                            consultation.patientName,
                                                            style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ),
                                                        Text(
                                                          "$month $year",
                                                          style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: AppSize.xxxSmall(context)),
                                                    Text(
                                                      consultation.vetName.toString(),
                                                      style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: AppPadding.small(context)),
                                          child: Row(
                                            children: [
                                              GlobalButton(
                                                ontap: () {
                                                  _fetchConsultationData(consultation.encounterId, showForms: false);
                                                },
                                                height: AppSize.forty(context),
                                                width: AppSize.medium(context),
                                                backgroundcolor: AppColors.secondaryColor,
                                                bordercolor: AppColors.secondaryColor,
                                                textcolor: AppColors.whiteColor, 
                                                text: isarabic ? "تفاصيل" : "Details",
                                                style: AppFontStyle.smalltextstyle(context, AppColors.whiteColor),
                                                context: context
                                              ),
                                              SizedBox(width: AppPadding.small(context)),
                                              Expanded(
                                                child: GlobalButton(
                                                  height: AppSize.forty(context),
                                                  width:double.infinity,
                                                  backgroundcolor: const Color.fromARGB(255, 249, 249, 249),
                                                  bordercolor: AppColors.primaryColor.withOpacity(0.3),
                                                  textcolor: AppColors.whiteColor,
                                                  ontap: (){
                                                    _fetchConsultationData(consultation.encounterId, showForms: true);
                                                  },
                                                  text: isarabic ? "النماذج" : "Forms",
                                                  style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
                                                  context: context
                                                ),
                                              ),
                                              SizedBox(width: AppPadding.small(context)),
                                              Expanded(
                                                child: GlobalButton(
                                                  height: AppSize.forty(context),
                                                  width: double.infinity,
                                                  backgroundcolor: AppColors.primaryColor,
                                                  bordercolor: AppColors.primaryColor,
                                                  textcolor: AppColors.whiteColor,
                                                  ontap: (){
                                                    _fetchrecordsData(consultation.encounterId);
                                                  },
                                                  text: isarabic ? "السجلات" : 'Records',
                                                  style: AppFontStyle.smalltextstyle(context, AppColors.whiteColor),
                                                  context: context
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          }),
                        ],
                      ),
                    );  
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: AppPadding.medium(context), left: AppPadding.medium(context), right: AppPadding.medium(context)),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: AppCurves.medium(context),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: AppPadding.medium(context)),
            child: GlobalButton(
              height: AppSize.sixtyfive(context),
              bordercolor: AppColors.primaryColor,
              backgroundcolor: AppColors.primaryColor,
              ontap: (){
                showServiceDialog(context);
              },
              text: isarabic ? 'احجز موعد' : 'Book Appointment',
              context: context,
              style: AppFontStyle.mediumtextstyle(context, AppColors.whiteColor),
            ),
          ),
        ),
      ),
    );
  }

  void showServiceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: AppCurves.small(context),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: AppPadding.huge(context), horizontal: AppPadding.large(context)),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    vetType = 'clinical';
                  });
                  _fetchVets();
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xffF6F6F6),
                    border: Border.all(color: AppColors.primaryColor.withOpacity(0.1)),
                    borderRadius: AppCurves.small(context),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppPadding.medium(context)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: AppSize.medium(context),
                          width: AppSize.medium(context),
                          padding: EdgeInsets.all(AppPadding.large(context)),
                          decoration: BoxDecoration(
                            borderRadius: AppCurves.small(context),
                            image: const DecorationImage(
                              image: AssetImage("asset/services/clinical.png"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Text(
                          isarabic ? "عيادي" : "Clinical",
                          style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: AppPadding.small(context)),
              GestureDetector(
                onTap: () {
                  setState(() {
                    vetType = 'grooming';
                  });
                  _fetchVets();
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xffF6F6F6),
                    border: Border.all(color: AppColors.primaryColor.withOpacity(0.1)),
                    borderRadius: AppCurves.small(context),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(AppPadding.medium(context)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: AppSize.medium(context),
                          width: AppSize.medium(context),
                          decoration: BoxDecoration(
                            borderRadius: AppCurves.small(context),
                            image: const DecorationImage(
                              image: AssetImage("asset/services/grooming.png"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Text(
                          isarabic ? "تزيين" : "Grooming",
                          style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  void showAllVetsDialog(BuildContext context, List<AllVetData> vetList) {
    showDialog(
      context: context,
      builder: (context) {
        int itemsPerPage = 4;
        int totalPages = (vetList.length / itemsPerPage).ceil();

        int _currentIndex = 0;
        PageController _pageController = PageController();

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                borderRadius: AppCurves.small(context),
              ),
              content: SizedBox(
                height: AppSize.extraHuge(context),
                width: AppSize.extraHuge(context),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: totalPages,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemBuilder: (context, pageIndex) {
                          int startIndex = pageIndex * itemsPerPage;

                          return Column(
                            children: List.generate(2, (rowIndex) {
                              return Flexible(
                                child: Row(
                                  children: List.generate(2, (colIndex) {
                                    int itemIndex = startIndex + (rowIndex * 2) + colIndex;

                                    if (itemIndex >= vetList.length) {
                                      return const Flexible(child: SizedBox());
                                    }

                                    final item = vetList[itemIndex];

                                    return Flexible(
                                      child: Padding(
                                        padding: EdgeInsets.all(AppPadding.small(context)),
                                        child: _vetItem(context, item),
                                      ),
                                    );
                                  }),
                                ),
                              );
                            }),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: AppPadding.medium(context)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(totalPages, (index) {
                        return GestureDetector(
                          onTap: () {
                            _pageController.animateToPage(
                              index,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentIndex == index
                                  ? AppColors.primaryColor
                                  : Colors.grey.shade400,
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _vetItem(BuildContext context, AllVetData item) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        Get.to(() => ConfirmAppointment(
          vetId: item.id, 
          vetName: item.name, 
          vetImage: item.profilePicture, 
          vetDesignation: item.designation, 
          vetQualification: item.qualification, 
          vetBio: item.bio, 
          vetLicenceNo: item.licenceNo,
          fid: widget.fid,
          type: vetType,
        ));
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xffF6F6F6),
          border: Border.all(
            color: AppColors.primaryColor.withOpacity(0.1),
          ),
          borderRadius: AppCurves.small(context),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppPadding.small(context)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                height: AppSize.medium(context),
                width: AppSize.medium(context),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade200,
                  border: Border.all(
                    color: AppColors.primaryColor.withOpacity(0.2),
                    width: 1.5,
                  ),
                  image: (item.profilePicture != null && item.profilePicture!.isNotEmpty)
                    ? DecorationImage(
                        image: NetworkImage(item.profilePicture!),
                        fit: BoxFit.cover,
                      )
                    : (item.profilePic != null && item.profilePic!.isNotEmpty)
                      ? DecorationImage(
                          image: NetworkImage(item.profilePic!),
                          fit: BoxFit.cover,
                        ) 
                      : null,
                ),
                child: (item.profilePicture == null || item.profilePicture!.isEmpty || item.profilePic == null || item.profilePic!.isEmpty)
                  ? Icon(Icons.person, size: 30, color: Colors.grey)
                  : null,
              ),
              Text(
                item.name ?? "No Data",
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppFontStyle.mediumtextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}