import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:petzon/basicpages/onbard/controller/post/models/error.dart';
import 'package:petzon/basicpages/onbard/views/booking_success.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';
import 'package:petzon/urls&keys/vetpms.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/snackbar/snack.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/button.dart';
import 'package:petzon/vetpms/controller/get/controller.dart';
import 'package:petzon/vetpms/model/get/get_available_slot.dart';
import 'package:petzon/vetpms/model/get/get_grooming_services.dart';
import 'package:petzon/vetpms/model/get/get_petpatients.dart';
import 'package:petzon/vetpms/model/post/appointment_booking.dart';

class ConfirmAppointment extends StatefulWidget {
  final String vetId;
  final String vetName;
  final String vetImage;
  final String vetDesignation;
  final String vetQualification;
  final String vetBio;
  final String vetLicenceNo;
  final String fid;
  final String type;

  const ConfirmAppointment({
    super.key,
    required this.vetId,
    required this.vetName,
    required this.vetImage,
    required this.vetDesignation,
    required this.vetQualification,
    required this.vetBio,
    required this.vetLicenceNo,
    required this.fid,
    required this.type,
  });

  @override
  State<ConfirmAppointment> createState() => _ConfirmAppointmentState();
}

class _ConfirmAppointmentState extends State<ConfirmAppointment> {
  TextEditingController petController = TextEditingController();
  final LanguageController languageController = Get.find();
  final VetPMSController vetpmscontroller = Get.put(VetPMSController());

  String selectedpetname = "";
  String selectedDate = "";
  String selectedRowDate = "";
  String selectedSlotstart = "";
  String selectedSlotend = "";

  List<String> customPetNames = []; // List to store custom pet names
  
  // Variables for selected values
  GroomServiceData? selectedGroomingService;
  String? selectedGroomingServiceID;
  String? selectedGroomingServiceName;
  Map<String, dynamic>? selectedAppointmentType;
  String appointmentType = "Grooming";
  String appointmentTypeId = "14";

  final List<DateTime> nextFiveDays =
      List.generate(5, (index) => DateTime.now().add(Duration(days: index)));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchPets();
      _setInitialDate();
    });
  }

  // Method to get all pets (API pets + custom pets)
  List<String> getAllPets() {
    List<String> allPets = [];
    // Add pets from API
    allPets.addAll(vetpmscontroller.petPatientsList.map((pet) => pet.patientName));
    // Add custom pet names
    allPets.addAll(customPetNames);
    return allPets;
  }

  void _setInitialDate() {
    final today = DateTime.now();
    final formattedToday = DateFormat('yyyy-MM-dd').format(today);
    setState(() {
      selectedDate = formattedToday;
      selectedRowDate = formattedToday;
    });
    _fetchavailable_slots();
    if (widget.type == "grooming") {
      _fetchgroomingservices();
    }
  }

  void _fetchPets() async {
    final storage = GetStorage();
    GetPetPatientsRequestModel requestModel = GetPetPatientsRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      fid: widget.fid,
      allBranchStatus: "1",
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "",
    );

    await vetpmscontroller.vetpmsAPIfunction(requestModel, "getPetPatients");
  }

  void _fetchavailable_slots() async {
    if (selectedDate.isEmpty) return;

    // Clear previous slots and reset selection
    setState(() {
      vetpmscontroller.availableSlotList.clear();
      selectedSlotstart = "";
      selectedSlotend = "";
    });

    final storage = GetStorage();
    GetAvailableSlotRequestModel requestModel = GetAvailableSlotRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      fid: widget.fid,
      allBranchStatus: "1",
      vet: widget.vetId,
      date: selectedDate,
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "",
    );

    await vetpmscontroller.vetpmsAPIfunction(requestModel, "getAvailableSlot");
    
    // Trigger rebuild to show newly fetched slots
    if (mounted) {
      setState(() {});
    }
  }

  void _fetchgroomingservices() async {
    final storage = GetStorage();
    GetGroomServicesRequestModel requestModel = GetGroomServicesRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      fid: widget.fid,
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "",
    );

    await vetpmscontroller.vetpmsAPIfunction(requestModel, "groomingServices");
    
    // Set default selected service if list is not empty
    if (vetpmscontroller.groomingServicesList.isNotEmpty) {
      setState(() {
        selectedGroomingService = vetpmscontroller.groomingServicesList.first;
        selectedGroomingServiceID = selectedGroomingService?.id;
        selectedGroomingServiceName = selectedGroomingService?.name;
      });
    }
  }

  void _bookappointment() async {
    final storage = GetStorage();
    
    // Validate required fields
    if (selectedSlotstart.isEmpty || selectedSlotend.isEmpty) {
      Snack().showFailedSnackbar("Error", "Please select a time slot");
      return;
    }
    
    SlotBookingRequestModel requestModel = SlotBookingRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      fid: widget.fid,
      allBranchStatus: "1",
      vet: widget.vetId,
      date: selectedDate,
      token: storage.read('token') ?? "",
      geo: storage.read('geo') ?? "",
      ownerName: selectedpetname,
      pet: selectedpetname,
      startTime: selectedSlotstart,
      endTime: selectedSlotend,
      type: appointmentTypeId,
      services: selectedGroomingServiceID ?? "",
    );

    // Show loading indicator
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      var response = await vetpmscontroller.vetpmsAPIfunction(requestModel, "slotBooking");
      
      // Close loading dialog
      Get.back();
      
      // Check if the response was successful by looking at the type
      if (response is SlotBookingResponseModel) {
        Snack().showOtpSuccessSnackbar("Success", response.message);
        
        Future.delayed(const Duration(seconds: 2), () {
          final serviceName = widget.type == "grooming" 
              ? (selectedGroomingServiceName ?? "Grooming")
              : appointmentType;

          final formattedDate = languageController.selectedLanguage.value == "arabic"
              ? _getArabicFullDate(selectedDate)
              : _getFormattedDateWithDay(selectedDate);
              
          final formattedTime = "${_formatTime(selectedSlotstart)} - ${_formatTime(selectedSlotend)}";

          final storage = GetStorage();

          Get.offAll(() => AppointmentSuccessScreen(
            petName: selectedpetname, 
            service: serviceName, 
            doctorName: widget.vetName, 
            date: selectedRowDate, 
            time: formattedTime, 
            appointmentId: response.appointmentId.toString(), 
            type: widget.type, 
            fid: widget.fid, 
            drImage: widget.vetImage, 
            designation: widget.vetDesignation, 
            selectedPetName: selectedpetname, 
            selectedDate: selectedDate, 
            selectedFormattedDate: formattedDate, 
            selectedSlotStart: selectedSlotstart, 
            selectedSlotEnd: selectedSlotend, 
            selectedService: serviceName, 
            selectedServiceId: selectedGroomingServiceID ?? "", 
            selectedgroomingprice: selectedGroomingService?.price.toString() ?? "", 
            appointmentType: appointmentType, 
            appointmentTypeId: appointmentTypeId, 
            ownerName: storage.read('name') ?? "", 
            allBranchStatus: '1', 
            drID: widget.vetId,
            message: response.message,
            status: response.status,
          ));
        });
      } 
      // Check if response is ErrorModel
      else if (response is ErrorModel) {
        Snack().showFailedSnackbar("Error", response.message ?? response.error ?? "Failed to book appointment");
      } 
      else {
        Snack().showFailedSnackbar("Error", "Failed to book appointment");
      }
    } catch (e) {
      // Close loading dialog if still open
      if (Get.isDialogOpen ?? false) Get.back();
      Snack().showFailedSnackbar("Error", "Something went wrong: ${e.toString()}");
    }
  }

  List<Map<String, dynamic>> appointmentTypes = [
    {"id": 1, "name": "New Consultation"},
    {"id": 2, "name": "Follow Up"},
    {"id": 3, "name": "Procedure"},
    {"id": 4, "name": "Vaccinations"},
    {"id": 5, "name": "Laboratory Tests"},
    {"id": 6, "name": "Imaging"},
    {"id": 9, "name": "Inpatients"},
    {"id": 10, "name": "Other"},
    {"id": 11, "name": "Schedule"},
    {"id": 15, "name": "Emergency"},
  ];

  void _confirmAppointment() {
    // Validation
    if (selectedpetname.isEmpty) {
      Snack().showFailedSnackbar("Error", "Please select a pet");
      return;
    }
    
    if (widget.type == "grooming" && selectedGroomingService == null) {
      Snack().showFailedSnackbar("Error", "Please select a grooming service");
      return;
    }
    
    if (widget.type == "clinical" && selectedAppointmentType == null) {
      Snack().showFailedSnackbar("Error", "Please select appointment type");
      return;
    }
    
    if (selectedSlotstart.isEmpty || selectedSlotend.isEmpty) {
      Snack().showFailedSnackbar("Error", "Please select a time slot");
      return;
    }
    
    final storage = GetStorage();
    String ownerName = storage.read('name') ?? '';
    
    // Show confirmation dialog
    showConfirmDialog(
      context: context,
      drName: widget.vetName,
      drImage: widget.vetImage,
      destination: widget.vetDesignation,
      type: widget.type,
      selectedPetName: selectedpetname,
      selectedDate: selectedRowDate,
      selectedFormattedDate: selectedDate,
      selectedSlotStart: selectedSlotstart,
      selectedSlotEnd: selectedSlotend,
      selectedService: selectedGroomingServiceName ?? "",
      selectedServiceId: selectedGroomingServiceID ?? "",
      selectedgroomingprice: selectedGroomingService?.price ?? "",
      appointmentType: appointmentType,
      appointmentTypeId: appointmentTypeId,
      petName: selectedpetname,
      ownerName: ownerName,
      fid: widget.fid,
      allBranchStatus: '1',
      drID: widget.vetId,
      onConfirm: () {
        _bookappointment();
        Future.delayed(const Duration(seconds: 2), () {
          Get.back();
        });
      },
    );
  }

  // Helper function to format date as "24 November 2026 Saturday"
  String _getFormattedDateWithDay(String dateString) {
    if (dateString.isEmpty) return "";
    
    DateTime date = DateTime.parse(dateString);
    
    // Format: "24 November 2026"
    String formattedDate = DateFormat('d MMMM yyyy').format(date);
    
    // Get day name
    String dayName = DateFormat('EEEE').format(date);
    
    // Combine: "24 November 2026 Saturday"
    return "$formattedDate $dayName";
  }

  // Helper function for Arabic format
  String _getArabicFullDate(String dateString) {
    if (dateString.isEmpty) return "";
    
    DateTime date = DateTime.parse(dateString);
    
    // Format day and month in Arabic
    String day = DateFormat('d').format(date);
    String month = _getArabicMonthName(date.month);
    String year = DateFormat('yyyy').format(date);
    String dayName = _getArabicDayName(date);
    
    return "$day $month $year $dayName";
  }

  // Function to get Arabic month names
  String _getArabicMonthName(int month) {
    switch (month) {
      case 1:
        return "يناير";
      case 2:
        return "فبراير";
      case 3:
        return "مارس";
      case 4:
        return "أبريل";
      case 5:
        return "مايو";
      case 6:
        return "يونيو";
      case 7:
        return "يوليو";
      case 8:
        return "أغسطس";
      case 9:
        return "سبتمبر";
      case 10:
        return "أكتوبر";
      case 11:
        return "نوفمبر";
      case 12:
        return "ديسمبر";
      default:
        return "";
    }
  }

  // Function to get Arabic day names
  String _getArabicDayName(DateTime date) {
    int weekday = date.weekday;
    switch (weekday) {
      case 1:
        return "الإثنين";
      case 2:
        return "الثلاثاء";
      case 3:
        return "الأربعاء";
      case 4:
        return "الخميس";
      case 5:
        return "الجمعة";
      case 6:
        return "السبت";
      case 7:
        return "الأحد";
      default:
        return "";
    }
  }

  String _formatTime(String time) {
    if (time.isEmpty) return "";
    final parts = time.split(":");
    if (parts.length < 2) return time;
    int hour = int.parse(parts[0]);
    String minute = parts[1];

    String period = hour >= 12 ? "PM" : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12;

    return "$hour:$minute $period";
  }

  void showConfirmDialog({
    required BuildContext context,
    required String drName,
    required String drImage,
    required String destination,
    required String type,
    required String selectedPetName,
    required String selectedDate,
    required String selectedFormattedDate,
    required String selectedSlotStart,
    required String selectedSlotEnd,
    required String selectedService,
    required String selectedServiceId,
    required String selectedgroomingprice,
    required String appointmentType,
    required String appointmentTypeId,
    required String petName,
    required String ownerName,
    required String fid,
    required String allBranchStatus,
    required String drID,
    required VoidCallback onConfirm,
  }) {
    final isArabic = languageController.selectedLanguage.value == "arabic";
    
    print("------ CONFIRM DATA ------");
    print("Doctor Name: $drName");
    print("Doctor Image: $drImage");
    print("Destination: $destination");
    print("Type: $type");
    print("Selected Pet Name: $selectedPetName");
    print("Selected Date: $selectedDate");
    print("Formatted Date: $selectedFormattedDate");
    print("Slot Start: $selectedSlotStart");
    print("Slot End: $selectedSlotEnd");
    print("Service: $selectedService");
    print("Service ID: $selectedServiceId");
    print("Grooming Price: $selectedgroomingprice");
    print("Appointment Type: $appointmentType");
    print("Appointment Type ID: $appointmentTypeId");
    print("Pet Name: $petName");
    print("Owner Name: $ownerName");
    print("FID: $fid");
    print("All Branch Status: $allBranchStatus");
    print("Doctor ID: $drID");
    print("--------------------------");
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: AppCurves.small(context),
          ),
          contentPadding: EdgeInsets.all(AppPadding.medium(context)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Doctor Info
                Row(
                  children: [
                    Container(
                      height: AppSize.eighty(context),
                      width: AppSize.eighty(context),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade200,
                        image: drImage.isNotEmpty
                            ? DecorationImage(
                                image: NetworkImage(drImage),
                                fit: BoxFit.cover,
                                onError: (_, __) {},
                              )
                            : null,
                      ),
                      child: drImage.isEmpty
                          ? Icon(Icons.person, size: AppSize.forty(context))
                          : null,
                    ),
                    SizedBox(width: AppPadding.ten(context)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(drName,
                              style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor)),
                          Text(destination,
                              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor)),
                          Text(type == "grooming" ? "Grooming" : "Clinical",
                              style: AppFontStyle.smalltextstyle(context, AppColors.greyColor)),
                        ],
                      ),
                    )
                  ],
                ),

                SizedBox(height: AppPadding.medium(context)),
                Divider(),
                SizedBox(height: AppPadding.ten(context)),

                /// Details
                _buildInfoRow(isArabic ? "الحيوان الأليف" : "Pet", selectedPetName),
                
                if (type == "grooming" && selectedService.isNotEmpty)
                  _buildInfoRow(isArabic ? "الخدمة" : "Service", selectedService),
                
                if (type == "clinical" && appointmentType.isNotEmpty)
                  _buildInfoRow(isArabic ? "نوع الموعد" : "Appointment Type", appointmentType),
                
                _buildInfoRow(isArabic ? "التاريخ" : "Date", _getFormattedDateWithDay(selectedDate)),
                _buildInfoRow(isArabic ? "الوقت" : "Time", "${_formatTime(selectedSlotStart)} - ${_formatTime(selectedSlotEnd)}"),
                _buildInfoRow(isArabic ? "المالك" : "Owner", ownerName),

                SizedBox(height: AppPadding.medium(context)),

                /// Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppColors.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: AppCurves.small(context),
                          ),
                        ),
                        child: Text(
                          isArabic ? "إلغاء" : "Cancel",
                          style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
                        ),
                      ),
                    ),
                    SizedBox(width: AppPadding.ten(context)),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onConfirm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: AppCurves.small(context),
                          ),
                        ),
                        child: Text(
                          isArabic ? "تأكيد" : "Confirm",
                          style: AppFontStyle.mediumtextstyle(context, AppColors.whiteColor),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppPadding.ten(context)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: AppFontStyle.smalltextstyle(context, AppColors.primaryColor),
            ),
          ),
        ],
      ),
    );
  }


  void showPetNameDialog(BuildContext context, bool isArabic) {
    petController.clear(); // Clear the controller each time
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: AppCurves.small(context),
          ),
          title: Text(
            isArabic ? "أدخل اسم الحيوان الأليف" : "Enter Pet Name",
            style: AppFontStyle.largetextstyle(context, AppColors.primaryColor),
          ),
          content: TextField(
            controller: petController,
            decoration: InputDecoration(
              hintText: isArabic ? "اسم الحيوان الأليف" : "Pet name",
              hintStyle: AppFontStyle.mediumtextstyle(context, AppColors.greyColor),
              border: OutlineInputBorder(
                borderRadius: AppCurves.small(context),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                isArabic ? "إلغاء" : "Cancel",
                style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: AppCurves.small(context),
                ),
              ),
              onPressed: () {
                String petName = petController.text.trim();
                if (petName.isNotEmpty) {
                  setState(() {
                    // Check if pet already exists to avoid duplicates
                    if (!getAllPets().contains(petName)) {
                      customPetNames.add(petName);
                      // Select the newly added pet
                      selectedpetname = petName;
                      Snack().showOtpSuccessSnackbar(
                        isArabic ? "تم الإضافة" : "Added", 
                        isArabic ? "تم إضافة الحيوان الأليف بنجاح" : "Pet added successfully"
                      );
                    } else {
                      Snack().showFailedSnackbar(
                        isArabic ? "خطأ" : "Error", 
                        isArabic ? "هذا الاسم موجود بالفعل" : "This pet name already exists"
                      );
                      // Still select the existing pet
                      selectedpetname = petName;
                    }
                  });
                  Navigator.pop(context);
                }
              },
              child: Text(
                isArabic ? "تأكيد" : "Submit",
                style: AppFontStyle.mediumtextstyle(context, AppColors.whiteColor),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isArabic = languageController.selectedLanguage.value == "arabic";

      return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.whiteColor,
          surfaceTintColor: AppColors.whiteColor,
          centerTitle: true,
          title: Text(
            isArabic ? "تأكيد الموعد" : "Confirm Appointment",
            style: AppFontStyle.xlargetextstyle(context, AppColors.primaryColor),
          ),
          elevation: 0,
        ),
        body: Padding(
          padding: EdgeInsets.all(AppPadding.medium(context)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Vet Info
                Column(
                  children: [
                    Container(
                      height: AppSize.medium(context),
                      width: AppSize.medium(context),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade200,
                        image: widget.vetImage.isNotEmpty
                            ? DecorationImage(
                                image: NetworkImage(widget.vetImage),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: widget.vetImage.isEmpty
                          ? Icon(Icons.person, size: AppSize.fifty(context))
                          : null,
                    ),
                    SizedBox(height: AppPadding.small(context)),
                    Text(widget.vetName,
                        style: AppFontStyle.xlargetextstyle(
                            context, AppColors.primaryColor)),
                    Text(widget.vetDesignation,
                        style: AppFontStyle.mediumtextstyle(
                            context, AppColors.greyColor)),
                  ],
                ),

                SizedBox(height: AppPadding.large(context)),

                /// Select Pet
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    isArabic ? "اختر حيوانك الأليف" : "Select Your Pet",
                    style: AppFontStyle.largetextstyle(
                        context, AppColors.primaryColor),
                  ),
                ),

                SizedBox(height: AppPadding.small(context)),

                SizedBox(
                  height: AppSize.forty(context),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: getAllPets().length + 1, // +1 for Add Pet button
                    itemBuilder: (context, index) {
                      // Add Pet button at the end
                      if (index == getAllPets().length) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedpetname = "";
                            });
                            showPetNameDialog(context, isArabic);
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: AppPadding.small(context)),
                            padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context)),
                            decoration: BoxDecoration(
                              color: selectedpetname == ""
                                  ? AppColors.secondaryColor
                                  : AppColors.whiteColor,
                              border: Border.all(color: AppColors.secondaryColor),
                              borderRadius: AppCurves.small(context),
                            ),
                            child: Center(
                              child: Text(
                                isArabic ? "إضافة حيوان" : "Add Pet",
                                style: AppFontStyle.smalltextstyle(
                                  context,
                                  selectedpetname == ""
                                      ? AppColors.whiteColor
                                      : AppColors.primaryColor,
                                ),
                              ),
                            ),
                          ),
                        );
                      }

                      final petName = getAllPets()[index];
                      final isCustomPet = customPetNames.contains(petName);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedpetname = petName;
                          });
                        },
                   
                        child: Container(
                          margin: EdgeInsets.only(right: AppPadding.small(context)),
                          padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context)),
                          decoration: BoxDecoration(
                            color: selectedpetname == petName
                                ? AppColors.secondaryColor
                                : AppColors.whiteColor,
                            border: Border.all(color: AppColors.secondaryColor),
                            borderRadius: AppCurves.small(context),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Text(
                                  petName,
                                  style: AppFontStyle.smalltextstyle(
                                    context,
                                    selectedpetname == petName
                                        ? AppColors.whiteColor
                                        : AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
                // Optional: Show instruction for removing pets
           

                SizedBox(height: AppPadding.large(context)),

                /// Service Selection - GROOMING
                if (widget.type == "grooming") ...[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      isArabic ? "اختر الخدمة" : "Select Service",
                      style: AppFontStyle.largetextstyle(
                          context, AppColors.primaryColor),
                    ),
                  ),
                  SizedBox(height: AppPadding.small(context)),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context)),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primaryColor, width: 1),
                      borderRadius: AppCurves.small(context),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<GroomServiceData>(
                        isExpanded: true,
                        hint: Text(isArabic ? "اختر الخدمة" : "Select Service"),
                        value: selectedGroomingService,
                        icon: Icon(Icons.keyboard_arrow_down_sharp, color: AppColors.primaryColor),
                        dropdownColor: AppColors.whiteColor,
                        items: vetpmscontroller.groomingServicesList.map((service) {
                          return DropdownMenuItem<GroomServiceData>(
                            value: service,
                            child: Text(
                              "${service.name} - ₹${service.price}",
                              overflow: TextOverflow.visible,
                              softWrap: true,
                              style: AppFontStyle.mediumtextstyle(
                                context, 
                                AppColors.primaryColor
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedGroomingService = value;
                            selectedGroomingServiceID = value?.id;
                            selectedGroomingServiceName = value?.name;
                          });
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: AppPadding.large(context)),
                ],

                /// Appointment Type Selection - CLINICAL
                if (widget.type == "clinical") ...[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      isArabic ? "نوع الموعد" : "Appointment Type",
                      style: AppFontStyle.largetextstyle(
                          context, AppColors.primaryColor),
                    ),
                  ),
                  SizedBox(height: AppPadding.small(context)),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context)),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primaryColor, width: 1),
                      borderRadius: AppCurves.small(context),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<Map<String, dynamic>>(
                        isExpanded: true,
                        hint: Text(isArabic ? "اختر النوع" : "Select Type"),
                        value: selectedAppointmentType,
                        icon: Icon(Icons.keyboard_arrow_down_sharp, color: AppColors.primaryColor),
                        dropdownColor: AppColors.whiteColor,
                        items: appointmentTypes.map((type) {
                          return DropdownMenuItem<Map<String, dynamic>>(
                            value: type,
                            child: Text(
                              type["name"],
                              overflow: TextOverflow.ellipsis,
                              style: AppFontStyle.mediumtextstyle(
                                context, 
                                AppColors.primaryColor
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedAppointmentType = value;
                            appointmentType = value!['name'];
                            appointmentTypeId = value!['id'].toString();
                          });
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: AppPadding.large(context)),
                ],

                /// Date Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isArabic ? "التاريخ والوقت" : "Date & Time",
                            style: AppFontStyle.largetextstyle(
                              context,
                              AppColors.primaryColor,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            isArabic
                                ? "عيادة بيطرية متعددة التخصصات على مدار 24 ساعة طوال أيام الأسبوع وواحدة من أوائل مراكز الرعاية البيطرية المتكاملة"
                                : "A 24×7 multispecialty pet hospital and one of the earliest full-service veterinary care centre",
                            style: AppFontStyle.twelvesmalltextstyle(
                              context,
                              AppColors.greyColor,
                            ),
                            maxLines: 5,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: AppPadding.small(context)),
                        ],
                      ),
                    ),
                    SizedBox(width: AppPadding.medium(context)),
                    GestureDetector(
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );

                        if (pickedDate != null) {
                          setState(() {
                            print('djdv');
                            print(pickedDate);

                            String formattedpickedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                            print(formattedpickedDate);
                            selectedDate = formattedpickedDate;
                            selectedRowDate = formattedpickedDate;
                          });
                          _fetchavailable_slots();
                        }
                      },
                      child: Card(
                        color: const Color.fromARGB(255, 255, 255, 255),
                        shadowColor: AppColors.primaryColor,
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: AppCurves.small(context),
                          side: BorderSide(color: AppColors.primaryColor, width: .1),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppPadding.medium(context),
                            vertical: AppPadding.small(context),
                          ),
                          child: ImageIcon(
                            AssetImage("asset/services/calendericon.png"),
                            color: AppColors.primaryColor,
                            size: AppSize.extraSmall(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: AppPadding.small(context)),

                SizedBox(
                  height: AppSize.ninety(context),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: nextFiveDays.length,
                    itemBuilder: (context, index) {
                      final date = nextFiveDays[index];
                      final formattedDate = DateFormat('yyyy-MM-dd').format(date);
                      final isToday = index == 0;
                      final dayName = isArabic 
                          ? _getArabicDayName(date)
                          : DateFormat('EEE').format(date);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedDate = formattedDate;
                            print(selectedDate);
                            selectedRowDate = formattedDate;
                          });
                          _fetchavailable_slots();
                        },
                        child: Container(
                          width: AppSize.eighty(context),
                          margin: EdgeInsets.only(right: AppPadding.small(context)),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: AppCurves.small(context),
                            color: selectedDate == formattedDate
                                ? AppColors.primaryColor
                                : AppColors.whiteColor,
                            border: Border.all(
                              color: AppColors.primaryColor.withOpacity(.5),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                DateFormat('dd').format(date),
                                style: AppFontStyle.largetextstyle(
                                  context,
                                  selectedDate == formattedDate
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                dayName,
                                style: AppFontStyle.smalltextstyle(
                                  context,
                                  selectedDate == formattedDate
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: AppPadding.large(context)),

                /// Selected Full Date with Day Name
                if (selectedDate.isNotEmpty)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          isArabic ? "التاريخ المختار : " : "Selected Date : ",
                          style: AppFontStyle.smalltextstyle(
                              context, AppColors.greyColor),
                        ),
                        SizedBox(width: AppPadding.small(context)),
                        Text(
                          isArabic 
                              ? _getArabicFullDate(selectedDate)
                              : _getFormattedDateWithDay(selectedDate),
                          style: AppFontStyle.mediumtextstyle(
                              context, AppColors.primaryColor),
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: AppPadding.large(context)),

                /// Available Slots Section Title
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    isArabic ? "اختر الوقت" : "Select Time Slot",
                    style: AppFontStyle.largetextstyle(
                        context, AppColors.primaryColor),
                  ),
                ),

                SizedBox(height: AppPadding.small(context)),

                /// Available Slots Dropdown
                if (vetpmscontroller.isLoading.value)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (vetpmscontroller.availableSlotList.isEmpty)
                  Center(
                    child: Column(
                      children: [
                        SizedBox(height: AppPadding.large(context)),

                        Icon(
                          Icons.access_time,
                          size: 50,
                          color: AppColors.greyColor,
                        ),
                        SizedBox(height: AppPadding.small(context)),
                        Text(
                          isArabic
                              ? "لا توجد مواعيد متاحة لهذا اليوم"
                              : "No slots available for this date",
                          style: AppFontStyle.mediumtextstyle(
                            context,
                            AppColors.greyColor,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: AppPadding.medium(context)),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primaryColor, width: 1),
                      borderRadius: AppCurves.small(context),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        hint: Text(
                          isArabic ? "اختر الوقت" : "Select Slot",
                          style: AppFontStyle.mediumtextstyle(
                            context,
                            AppColors.greyColor,
                          ),
                        ),
                        value: selectedSlotstart.isNotEmpty ? selectedSlotstart : null,
                        icon: Icon(Icons.keyboard_arrow_down_sharp, color: AppColors.primaryColor),
                        dropdownColor: AppColors.whiteColor,
                        items: vetpmscontroller.availableSlotList
                            .where((slot) => slot.start.isNotEmpty && slot.end.isNotEmpty)
                            .toSet()
                            .toList()
                            .map((slot) {
                              return DropdownMenuItem<String>(
                                value: slot.start,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      slot.formattedSlot,
                                      style: AppFontStyle.mediumtextstyle(
                                        context,
                                        AppColors.primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            })
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            final selectedSlot = vetpmscontroller.availableSlotList
                                .firstWhere((slot) => slot.start == value);
                            
                            setState(() {
                              selectedSlotstart = selectedSlot.start;
                              selectedSlotend = selectedSlot.end;
                            });
                          }
                        },
                      ),
                    ),
                  ),
           
                SizedBox(height: AppPadding.large(context)),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(
            bottom: AppPadding.medium(context), 
            left: AppPadding.medium(context), 
            right: AppPadding.medium(context)
          ),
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
                ontap: _confirmAppointment,
                text: isArabic ? "تأكيد الموعد" : "Confirm Appointment",
                context: context,
                style: AppFontStyle.mediumtextstyle(context, AppColors.whiteColor),
              ),
            ),
          ),
        ),
      );
    });
  }
}