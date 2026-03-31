// downloadfile.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:petzon/utils/snackbar/snack.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:open_filex/open_filex.dart';

class PdfDownloadController extends GetxController {
  var downloadingIndex = (-1).obs;
  var progress = 0.0.obs;

  CancelToken? _cancelToken;

  // 🔔 Local Notification Plugin
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  @override
  void onInit() {
    super.onInit();
    _initNotification();
  }

  // ✅ Initialize Notification
  Future<void> _initNotification() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(android: androidSettings);

    await _notifications.initialize(settings: settings);
  }

  // ✅ Show Notification
  Future<void> _showNotification(String title, String body) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'download_channel',
      'Downloads',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails details =
        NotificationDetails(android: androidDetails);

    await _notifications.show(
      id: 0,
      title: title,
      body: body,
      notificationDetails: details,
    );
  }

  // ✅ Public Download Method
  Future<void> downloadPdf(String url, String fileName, int index) async {
    if (Platform.isAndroid) {
      if (await Permission.storage.request().isGranted ||
          await Permission.manageExternalStorage.request().isGranted) {
        _startDownload(url, fileName, index);
      } else {
        Snack().showFailedSnackbar(
          'Permission Denied',
          'Storage permission is required to download files',
        );
      }
    } else {
      _startDownload(url, fileName, index);
    }
  }

Future<void> _startDownload(String url, String fileName, int index) async {
  try {
    _cancelToken = CancelToken();
    downloadingIndex.value = index;
    progress.value = 0.0;

    Directory? directory;

    if (Platform.isAndroid) {
      directory = Directory('/storage/emulated/0/Download');
    } else {
      directory = await getApplicationDocumentsDirectory();
    }

    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }

    String savePath = '${directory.path}/$fileName.pdf';

    Dio dio = Dio();

    await dio.download(
      url,
      savePath,
      cancelToken: _cancelToken,
      onReceiveProgress: (received, total) {
        if (total != -1) {
          progress.value = (received / total) * 100;
        }
      },
    );

    // ✅ Reset state
    downloadingIndex.value = -1;
    progress.value = 0.0;

    Snack().showOtpSuccessSnackbar(
      'Download Complete',
      '$fileName.pdf saved in Downloads',
    );

    _showNotification(
      'Download Complete',
      '$fileName.pdf saved in Downloads',
    );

    // ✅ 🔥 OPEN FILE HERE
    await OpenFilex.open(savePath);

  } catch (e) {
    downloadingIndex.value = -1;
    progress.value = 0.0;

    Snack().showFailedSnackbar(
      'Download Failed',
      'Error: $e',
    );

    _showNotification(
      'Download Failed',
      'Something went wrong',
    );
  }
}  void cancelDownload() {
    _cancelToken?.cancel('cancelled');

    _showNotification(
      'Download Cancelled',
      'Your file download was cancelled',
    );

    downloadingIndex.value = -1;
    progress.value = 0.0;
  }
}