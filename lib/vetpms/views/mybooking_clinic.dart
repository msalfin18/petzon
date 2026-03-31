import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:petzon/basicpages/onbard/views/alerttext.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart' show AppCurves;
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/widgets/button.dart';
import 'package:petzon/utils/widgets/globalcontainer.dart';
import 'package:petzon/vetpms/controller/get/controller.dart';
import 'package:petzon/vetpms/model/get/get_bookings.dart';

class MyBookingsClinic extends StatefulWidget {
  final String fid;


  const MyBookingsClinic({super.key, required this.fid});

  @override
  State<MyBookingsClinic> createState() => _MyBookingsClinicState();
}

class _MyBookingsClinicState extends State<MyBookingsClinic> {
    // ✅ Fix: Use Get.find() instead of Get.put() to avoid duplicate registration
  final VetPMSController vetpmscontroller = Get.find<VetPMSController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchAppointments();
    });
  }

  void _fetchAppointments() {
    final storage = GetStorage();
    GetAppointmentRequestModel requestModel = GetAppointmentRequestModel(
      countryCode: storage.read('cc') ?? "",
      phone: storage.read('mobile') ?? "",
      email: storage.read('email') ?? "",
      fid: widget.fid,
      geo: storage.read('geo') ?? "",
      token: storage.read('token') ?? "",
    );

    vetpmscontroller.vetpmsAPIfunction(requestModel, "get_appointments");
  }


String _formatDateTime(String dateTimeString) {
  if (dateTimeString.isEmpty) return "";

  DateTime dateTime = DateTime.parse(dateTimeString);

  // Example: 16 May 2026, 10:30 AM
  return DateFormat('d MMM yyyy, hh:mm a').format(dateTime);
}

String _formatTime(String dateTimeString) {
  if (dateTimeString.isEmpty) return "";

  DateTime dateTime = DateTime.parse(dateTimeString);

  // Example: 11:00 AM
  return DateFormat('hh:mm a').format(dateTime);
}


  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (vetpmscontroller.isAppointmentsLoading.value) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (vetpmscontroller.appointmentList.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("No appointments found"),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: vetpmscontroller.appointmentList.length,
          itemBuilder: (context, index) {
            AppointmentData appointment =
                vetpmscontroller.appointmentList[index];

            return Padding(
              padding: EdgeInsets.symmetric(
                  vertical: AppPadding.extraSmall(context)),
              child: Globalcontainer(
                isShadow: true,
                height: 75,
                bordercolor: Colors.transparent,
                bgcolor: AppColors.whiteColor,
                BorderRadius: AppCurves.small(context),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.medium(context),
                      vertical: AppPadding.small(context)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              appointment.patientName ?? 'No Name',
                              style: AppFontStyle.mediumtextstyle(
                                  context, AppColors.primaryColor),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                         
                            Text(
                              appointment.status ?? 'No Status',
                              style: AppFontStyle.xsmalltextstyle(
                                  context, AppColors.greyColor),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),

                        Text(
  "${_formatDateTime(appointment.start)} - ${_formatTime(appointment.end)}",
  style: AppFontStyle.xsmalltextstyle(
      context, AppColors.primaryColor),
  overflow: TextOverflow.ellipsis,
  maxLines: 1,
),




                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          _showAppointmentDialog(appointment);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: AppCurves.small(context),
                          ),
                        ),
                        child: Text(
                          "View",
                          style: AppFontStyle.smalltextstyle(
                              context, AppColors.whiteColor),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

void _showAppointmentDialog(AppointmentData appointment) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: AppCurves.small(context),
        ),
        contentPadding: EdgeInsets.zero,
        content: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.large(context),
            vertical: AppPadding.extraLarge(context),
          ),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: AppCurves.small(context),
          ),
          child: SingleChildScrollView( // ✅ prevents overflow
            child: Column(
              children: [

                AppointmentDetailRow(
                  label: 'Booking ID',
                  value: appointment.id,
                ),

                SizedBox(height: AppPadding.small(context)),

                AppointmentDetailRow(
                  label: 'Pet name',
                  value: appointment.patientName,
                ),

                SizedBox(height: AppPadding.small(context)),

                AppointmentDetailRow(
                  label: 'Service',
                  value: appointment.appointmentType,
                ),

                SizedBox(height: AppPadding.small(context)),

                AppointmentDetailRow(
                  label: 'Doctor',
                  value: appointment.vet,
                ),

                SizedBox(height: AppPadding.small(context)),

                AppointmentDetailRow(
                  label: 'Date',
                  value: _formatDateTime(appointment.start),
                ),

                SizedBox(height: AppPadding.small(context)),

                AppointmentDetailRow(
                  label: 'Time',
                  value:
                      "${_formatTime(appointment.start)} - ${_formatTime(appointment.end)}",
                ),

                SizedBox(height: AppPadding.small(context)),

                AppointmentDetailRow(
                  label: 'Status',
                  value: appointment.status,
                ),

                SizedBox(height: AppPadding.small(context)),

                AppointmentDetailRow(
                  label: 'Remarks',
                  value: appointment.remarks.isEmpty
                      ? "No remarks"
                      : appointment.remarks,
                ),
              ],
            ),
          ),
        ),

        // ✅ Actions (Close button)
        actions: [
          GlobalButton(
            height: 40,
            context: context,
            ontap: () => Navigator.pop(context),
            text: "Close",
            textcolor: AppColors.primaryColor,
            
          ),
        ],
      );
    },
  );
}


}