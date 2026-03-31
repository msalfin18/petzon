import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petzon/basicpages/onbard/views/alerttext.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/button.dart';
import 'package:get/get.dart';
import 'package:petzon/basicpages/bottombar/bottom_bar.dart';

class AppointmentSuccessScreen extends StatefulWidget {
  final String petName;
  final String service;
  final String doctorName;
  final String date;
  final String time;
  final String appointmentId;
  final String type;
  final String fid;
  final String drImage;
  final String designation;
  final String selectedPetName;
  final String selectedDate;
  final String selectedFormattedDate;
  final String selectedSlotStart;
  final String selectedSlotEnd;
  final String selectedService;
  final String selectedServiceId;
  final String selectedgroomingprice;
  final String appointmentType;
  final String appointmentTypeId;
  final String ownerName;
  final String allBranchStatus;
  final String drID;
  final String message;
  final String status;  


   AppointmentSuccessScreen({
    super.key,
    required this.petName,
    required this.service,
    required this.doctorName,
    required this.date,
    required this.time,
    required this.appointmentId,
    required this.type,
    required this.fid,
    required this.drImage,
    required this.designation,
    required this.selectedPetName,
    required this.selectedDate,
    required this.selectedFormattedDate,
    required this.selectedSlotStart,
    required this.selectedSlotEnd,
    required this.selectedService,
    required this.selectedServiceId,
    required this.selectedgroomingprice,
    required this.appointmentType,
    required this.appointmentTypeId,
    required this.ownerName,
    required this.allBranchStatus,
    required this.drID,
    required this.message,
    required this.status,
  });


  @override
  State<AppointmentSuccessScreen> createState() =>
      _AppointmentSuccessScreenState();
}

class _AppointmentSuccessScreenState extends State<AppointmentSuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.large(context)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 3),

              // Success Icon with Animation
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: AppSize.mediumlarge(context),
                  height: AppSize.mediumlarge(context),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF4CAF50).withOpacity(0.15),
                  ),
                  child: Center(
                    child: Container(
                      width: AppSize.medium(context),
                      height: AppSize.medium(context),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF4CAF50),
                      ),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: AppIconSize.extrahuge(context),
                      ),
                    ),
                  ),
                ),
              ),

               SizedBox(height: AppPadding.medium(context)),

              // Title
              FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    Text(
                      '${widget.status.toUpperCase()}',
                      style: AppFontStyle.largetextstyle(context, AppColors.greyColor),
                    ),
                    // SizedBox(height: 4),
                    Text(
                      widget.message,
                      style: AppFontStyle.xlargetextstyle(context, AppColors.primaryColor),
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppPadding.large(context)),

              // Details Card
              FadeTransition(
                opacity: _fadeAnimation,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.large(context),
                    vertical: AppPadding.extraLarge(context),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: AppCurves.small(context),
                  ),
                  child: 
                  Column(
                    children: [
                      AppointmentDetailRow(label: 'Booking ID', value: '${widget.appointmentId}'),
                      SizedBox(height: AppPadding.medium(context)),
                      AppointmentDetailRow(label: 'Pet name', value: widget.petName),
                      SizedBox(height: AppPadding.medium(context)),
                      AppointmentDetailRow(
                        label: 'Service',
                        value: '${widget.type} ${widget.selectedService} ',
                      ),
                      SizedBox(height: AppPadding.medium(context)),
                      AppointmentDetailRow(
                        label: 'Doctor',
                        value: '${widget.doctorName} ${widget.designation}',
                      ),
                      SizedBox(height: AppPadding.medium(context)),
                      AppointmentDetailRow(
                        label: 'Date',
                        value: widget.selectedFormattedDate,
                      ),
                      SizedBox(height: AppPadding.medium(context)),
                      AppointmentDetailRow(
                        label: 'Time',
                        value: widget.time,
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(flex: 3),

              // Done Button
              FadeTransition(
                opacity: _fadeAnimation,
                child: SizedBox(
                  width: double.infinity,
                  height: AppSize.sixtyfive(context),
                  child: GlobalButton(
                    ontap: () {
                      Get.offAll(() => const HomebottomBar(navindex: 1,));
                    },
                    text: 'Done',
                    context: context,
                    backgroundcolor: AppColors.primaryColor,
                    textcolor: AppColors.whiteColor,
                    style: AppFontStyle.largetextstyle(
                      context,
                      AppColors.whiteColor,
                    ),
                  ),
                ),
              ),

               SizedBox(height: AppPadding.large(context)),
            ],
          ),
        ),
      ),
    );
  }
}


