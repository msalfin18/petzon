import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/widgets/button.dart';

class AppointmentSuccessScreen extends StatefulWidget {
  const AppointmentSuccessScreen({super.key});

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
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF4CAF50).withOpacity(0.15),
                  ),
                  child: Center(
                    child: Container(
                      width: 100,
                      height: 100,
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

              const SizedBox(height: 20),

              // Title
              FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    Text(
                      'Appointment',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        color: AppColors.greyColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // SizedBox(height: 4),
                    Text(
                      'Successfully Booked',
                      style: GoogleFonts.inter(
                        fontSize: 26,
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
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
                  child: Column(
                    children: [
                      _AppointmentDetailRow(label: 'Pet name', value: 'Dog'),
                      SizedBox(height: AppPadding.medium(context)),
                      _AppointmentDetailRow(
                        label: 'Service',
                        value: 'Medical checkup',
                      ),
                      SizedBox(height: AppPadding.medium(context)),
                      _AppointmentDetailRow(
                        label: 'Doctor name',
                        value: 'Prakash',
                      ),
                      SizedBox(height: AppPadding.medium(context)),
                      _AppointmentDetailRow(
                        label: 'Date',
                        value: '27 Wednesday',
                      ),
                      SizedBox(height: AppPadding.medium(context)),
                      _AppointmentDetailRow(
                        label: 'Time',
                        value: '8.30 pm to 9 pm',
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
                  height: 56,
                  child: GlobalButton(
                    ontap: () {
                      // Handle done action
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

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppointmentDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _AppointmentDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: AppPadding.baseWidth / 3.5,
          child: Text(
            label,
            style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
          ),
        ),
        Text(
          value,
          style: AppFontStyle.mediumtextstyle(context, AppColors.primaryColor),
        ),
      ],
    );
  }
}
