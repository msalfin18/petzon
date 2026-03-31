import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  static Future<void> makePhoneCall(String phoneNumber, BuildContext context) async {
    if (phoneNumber.isEmpty) {
      _showSnackBar(context, "Phone number not available");
      return;
    }
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await _launchUrl(launchUri, context, "Could not launch phone dialer");
  }

  static Future<void> sendEmail(String email, BuildContext context) async {
    if (email.isEmpty) {
      _showSnackBar(context, "Email address not available");
      return;
    }
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    await _launchUrl(emailUri, context, "Could not launch email app");
  }

  static Future<void> sendSMS(String phoneNumber, BuildContext context) async {
    if (phoneNumber.isEmpty) {
      _showSnackBar(context, "Phone number not available");
      return;
    }
    final Uri smsUri = Uri(scheme: 'sms', path: phoneNumber);
    await _launchUrl(smsUri, context, "Could not launch SMS app");
  }

  static Future<void> openMap(String address, String city, String state, BuildContext context) async {
    String query = "$address $city $state";
    final Uri googleMapUri = Uri.parse("https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}");
    await _launchUrl(googleMapUri, context, "Could not open maps", mode: LaunchMode.externalApplication);
  }

  static Future<void> openUrl(String url, BuildContext context) async {
    final uri = Uri.parse(url);
    await _launchUrl(uri, context, "Could not open link");
  }

  static Future<void> _launchUrl(Uri uri, BuildContext context, String errorMessage, {LaunchMode mode = LaunchMode.platformDefault}) async {
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: mode);
      } else {
        _showSnackBar(context, errorMessage);
      }
    } catch (e) {
      _showSnackBar(context, "Error: $e");
    }
  }

  static void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
}