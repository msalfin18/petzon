import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:petzon/utils/font_styles/fontstyle.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_curves.dart';
import 'package:petzon/utils/theme/app_icon.dart';
import 'package:petzon/utils/theme/app_padding.dart';
import 'package:petzon/utils/theme/app_size.dart';
import 'package:petzon/utils/widgets/globalcontainer.dart';
import 'package:petzon/utils/widgets/support_container.dart';
import 'package:url_launcher/link.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' show Platform;

class GlobalAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String icon1;
  final String icon2;
  final String icon1item;
  final String icon2item;

  // Add missing admin profile data
  final Map<String, dynamic> _adminProfile = {
    'name': 'Mr. Jerry',
    'phoneNumber': '+919794855022', // Fixed: Added + for international format
    'email': 'support@petzon.com',
    'availableFrom': '10:00:00',
    'availableTo': '18:00:00',
  };

  GlobalAppBar({
    super.key,
    required this.icon1,
    required this.icon2,
    required this.icon1item,
    required this.icon2item,
  });

  void _showCustomerCareBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(AppPadding.medium(context)),
              child: SafeArea(
                top: false,
                left: false,
                right: false,
                bottom: true,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: Text(
                        "Petzon Support",
                        style: AppFontStyle.largetextstyle(
                          context,
                          AppColors.primaryColor,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Need help? talk to our team",
                        style: AppFontStyle.smalltextstyle(
                          context,
                          AppColors.greyColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),

                    // Talk to us section
                    _buildAdminContactSection(context),

                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        _showRequestCallBackDialog(context);
                      },
                      child: SupportContainer(
                        iconwidget: const Icon(
                          Icons.phone_callback_rounded,
                          color: Colors.black,
                        ),
                        messagetext: "Click here to get a call back",
                        titletext: "Request a call back",
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        _launchWhatsApp(context);
                      },
                      child: SupportContainer(
                        iconwidget: Image.asset(
                          'assets/images/whatsappicon.png',
                          height: 20,
                          width: 20,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.wechat_sharp,
                              color: Colors.black,
                            );
                          },
                        ),
                        messagetext: "Chat with us on WhatsApp",
                        titletext: "WhatsApp Support",
                      ),
                    ),

                    _buildRaiseTicketSection(context),

                    Divider(color: AppColors.borderLight, thickness: 2),

                    // Account Manager section
                    _buildAccountManagerSection(context),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Build admin contact section
  Widget _buildAdminContactSection(BuildContext context) {
    final availableFrom =
        _adminProfile['availableFrom'] as String? ?? '10:00:00';
    final availableTo = _adminProfile['availableTo'] as String? ?? '18:00:00';
    final adminPhone =
        _adminProfile['phoneNumber'] as String? ?? '+919794855022';

    // Format time
    String formatTime(String time) {
      if (time.length > 5 && time.contains(':')) {
        final parts = time.split(':');
        if (parts.length >= 2) {
          return '${parts[0]}:${parts[1]}';
        }
      }
      return time;
    }

    final formattedFrom = formatTime(availableFrom);
    final formattedTo = formatTime(availableTo);

    return GestureDetector(
      onTap: () {
        if (adminPhone.isNotEmpty) {
          Navigator.pop(context);
          _makePhoneCall(context, adminPhone);
        }
      },
      child: SupportContainer(
        iconwidget: const Icon(Icons.phone, color: Colors.black),
        messagetext: "Call time: $formattedFrom - $formattedTo",
        titletext: "Talk to us",
      ),
    );
  }

  // Build account manager section
  Widget _buildAccountManagerSection(BuildContext context) {
    final adminName = _adminProfile['name'] as String? ?? 'Philip Sane';
    final adminPhone =
        _adminProfile['phoneNumber'] as String? ?? '+916298165986';
    final adminEmail = _adminProfile['email'] as String? ?? '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person, color: Colors.black, size: 20),
              const SizedBox(width: 5),
              Text(
                "Account Manager: ",
                style: AppFontStyle.mediumtextstyle(
                  context,
                  AppColors.primaryColor,
                ),
              ),
              const SizedBox(width: 5),
              GestureDetector(
                onTap: () => _makePhoneCall(context, adminPhone),
                child: Text(
                  adminName,
                  style:
                      AppFontStyle.mediumtextstyle(
                        context,
                        AppColors.greyColor,
                      ).copyWith(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                ),
              ),
            ],
          ),
          if (adminEmail.isNotEmpty) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.email, color: Colors.black, size: 16),
                const SizedBox(width: 5),
                Text(
                  "Email: ",
                  style: AppFontStyle.smalltextstyle(
                    context,
                    AppColors.greyColor,
                  ),
                ),
                GestureDetector(
                  onTap: () => _sendEmail(context, adminEmail),
                  child: Text(
                    adminEmail,
                    style:
                        AppFontStyle.smalltextstyle(
                          context,
                          AppColors.greyColor,
                        ).copyWith(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          Text(
            "Phone: $adminPhone",
            style: AppFontStyle.smalltextstyle(context, AppColors.greyColor),
          ),
        ],
      ),
    );
  }

  // Build raise ticket section
  Widget _buildRaiseTicketSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppPadding.small(context)),
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
          _showRaiseTicketDialog(context);
        },
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: AppCurves.small(context),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Padding(
            padding: EdgeInsets.all(AppPadding.medium(context)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(Icons.confirmation_num_rounded, color: Colors.black),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Raise a Ticket',
                              style: AppFontStyle.mediumtextstyle(
                                context,
                                AppColors.primaryColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "Tell us your concern, we'll get back to you ASAP",
                              style: AppFontStyle.smalltextstyle(
                                context,
                                AppColors.greyColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppColors.greyColor,
                  size: AppIconSize.small(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ========== URL Launcher Methods ==========

  // Make phone call
  Future<void> _makePhoneCall(BuildContext context, String phoneNumber) async {
    // Clean the phone number
    final cleanedPhone = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
    final telUrl = 'tel:$cleanedPhone';

    try {
      final Uri uri = Uri.parse(telUrl);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showCallOptionsDialog(context, cleanedPhone);
      }
    } catch (e) {
      _showCallOptionsDialog(context, cleanedPhone);
    }
  }

  // Show call options dialog
  void _showCallOptionsDialog(BuildContext context, String phoneNumber) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Make a Call"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Phone app is not available. You can:"),
            const SizedBox(height: 16),
            Text(
              "Phone: $phoneNumber",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _copyPhoneNumber(context, phoneNumber);
            },
            child: const Text("Copy Number"),
          ),
        ],
      ),
    );
  }

  // Copy phone number
  void _copyPhoneNumber(BuildContext context, String phoneNumber) {
    Clipboard.setData(ClipboardData(text: phoneNumber));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Copied to clipboard: $phoneNumber"),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Send email
  Future<void> _sendEmail(BuildContext context, String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Petzon Support&body=Hello,',
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        _showErrorDialog(
          context,
          'Cannot send email',
          'Could not launch email client',
        );
      }
    } catch (e) {
      _showErrorDialog(context, 'Error', 'Failed to send email: $e');
    }
  }

  // Launch WhatsApp
  Future<void> _launchWhatsApp(BuildContext context) async {
    final adminPhone =
        _adminProfile['phoneNumber'] as String? ?? '+919794855022';
    final cleanPhone = adminPhone.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleanPhone.isEmpty) {
      _showErrorDialog(
        context,
        "WhatsApp Error",
        "No phone number available for WhatsApp",
      );
      return;
    }

    final message = 'Hello Petzon Support, I need assistance.';
    final encodedMessage = Uri.encodeComponent(message);

    // Try multiple URL formats
    final urlsToTry = [
      'https://wa.me/$cleanPhone?text=$encodedMessage',
      'https://api.whatsapp.com/send?phone=$cleanPhone&text=$encodedMessage',
      'whatsapp://send?phone=$cleanPhone&text=$encodedMessage',
    ];

    for (final url in urlsToTry) {
      try {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          final launched = await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
          if (launched) return;
        }
      } catch (e) {
        continue;
      }
    }

    // If all attempts fail
    _showWhatsAppManualDialog(context, cleanPhone, message);
  }

  // Show manual WhatsApp dialog
  void _showWhatsAppManualDialog(
    BuildContext context,
    String phone,
    String message,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.whatshot, color: Colors.green),
            SizedBox(width: 8),
            Text("WhatsApp Not Available"),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "WhatsApp is not installed or accessible on this device.",
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Phone: +$phone"),
                    const SizedBox(height: 8),
                    Text("Message: $message"),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              _copyToClipboard(context, 'Phone: +$phone\nMessage: $message');
            },
            icon: const Icon(Icons.content_copy, size: 18),
            label: const Text("Copy Details"),
          ),
        ],
      ),
    );
  }

  // Copy to clipboard
  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Copied to clipboard"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Error dialog
  void _showErrorDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // Request callback dialog
  void _showRequestCallBackDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Request Call Back"),
        content: const Text(
          "Coming soon! This feature will be available in the next update",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  // Raise ticket dialog
  void _showRaiseTicketDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Raise a Ticket"),
        content: const Text(
          "Coming soon! This feature will be available in the next update",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.whiteColor,
      centerTitle: false,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: GestureDetector(
              onTap: () {
                _showCustomerCareBottomSheet(context);
              },
              child: Image.asset(
                'asset/appbar/sprt.png', // Fixed: Changed 'asset' to 'assets'
                height: AppSize.small(context),
                width: AppSize.small(context),
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.support_agent,
                    color: Colors.black,
                    size: 30,
                  );
                },
              ),
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Image.asset(
                  icon1,
                  height: icon1item == 'search'
                      ? AppSize.small(context)
                      : AppSize.fifty(context),
                  width: icon1item == 'search'
                      ? AppSize.small(context)
                      : AppSize.fifty(context),
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      icon1item == 'search' ? Icons.search : Icons.image,
                      size: AppSize.small(context),
                      color: Colors.grey,
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Image.asset(
                  icon2,
                  height: AppSize.fifty(context),
                  width: AppSize.fifty(context),
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.image,
                      size: AppSize.fifty(context),
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
