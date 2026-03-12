import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';


class Permissions {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  Future<int> _androidSDK() async {
    if (!Platform.isAndroid) return 0;
    final info = await _deviceInfo.androidInfo;
    return info.version.sdkInt;
  }

  /// Ask for gallery / storage permission
  Future<bool> askStoragePermission() async {
    PermissionStatus status;

    if (Platform.isAndroid) {
      final sdk = await _androidSDK();

      if (sdk >= 33) {
        // Android 13+: Use photos/media permission
        status = await Permission.photos.status;
        if (!status.isGranted) status = await Permission.photos.request();
      } else {
        // Older Android: Use storage permission
        status = await Permission.storage.status;
        if (!status.isGranted) status = await Permission.storage.request();
      }
    } else if (Platform.isIOS) {
      // iOS: photo library access
      status = await Permission.photos.status;
      if (!status.isGranted) status = await Permission.photos.request();
    } else {
      return false;
    }

    if (status.isPermanentlyDenied) {
      await openAppSettings();
    }

    return status.isGranted;
  }

  /// Ask for notification permission (Android only - for POST_NOTIFICATIONS on API 33+)
  /// iOS handles permissions through Firebase requestPermission()
  Future<bool> askNotificationPermission() async {
    try {
      if (Platform.isAndroid) {
        final sdk = await _androidSDK();
        
        // Android 13+ requires POST_NOTIFICATIONS permission
        if (sdk >= 33) {
          var status = await Permission.notification.status;
          debugPrint('📳 Android 13+ notification status: $status');
          
          if (status.isDenied) {
            status = await Permission.notification.request();
            debugPrint('📳 Android permission request result: $status');
          }
          
          if (status.isPermanentlyDenied) {
            debugPrint('⚠️ Android notification permission permanently denied');
            return false;
          }
          
          final granted = status.isGranted;
          debugPrint('✅ Android 13+ notification permission: $granted');
          return granted;
        } else {
          // Android < 13: notifications are auto-granted
          debugPrint('✅ Android < 13: notifications auto-granted');
          return true;
        }
      } else if (Platform.isIOS) {
        // iOS: Permission is handled by Firebase.requestPermission()
        debugPrint('ℹ️ iOS: Notification permission handled by Firebase');
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('❌ Error requesting notification permission: $e');
      return false;
    }
  }

  /// Ask for camera permission
  Future<bool> askCameraPermission() async {
    var status = await Permission.camera.status;

    if (!status.isGranted) {
      status = await Permission.camera.request();
    }

    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }

    return status.isGranted;
  }
}
