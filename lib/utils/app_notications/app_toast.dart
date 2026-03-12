// import 'package:athmasakhi/main.dart';
// import 'package:athmasakhi/utils/theme/app_colors.dart';
// import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_icon.dart';

enum ToastType { warning, information, error, success }

class AppToast {
  static OverlayEntry? _currentToast;

  static void show(String message, {ToastType type = ToastType.information}) {
    // final overlay = AppNavigator.toastNavigatorKey.currentState?.overlay;
    // if (overlay == null) return;

    _currentToast?.remove();

    final iconAndColor = _getStyle(type);
    final icon = iconAndColor.$1;
    final color = iconAndColor.$2;

    _currentToast = OverlayEntry(
      builder: (context) => SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: backGroundColor(type),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: backGroundColor(type).withValues(alpha: 0.10),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 25,
                    height: 25,
                    child: Center(
                      child: Icon(
                        icon,
                        color: color,
                        size: AppIconSize.large(context),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      message,
                      style: const TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    // overlay.insert(_currentToast!);

    Future.delayed(const Duration(seconds: 3), () {
      _currentToast?.remove();
      _currentToast = null;
    });
  }

  static (IconData, Color) _getStyle(ToastType type) {
    switch (type) {
      case ToastType.warning:
        return (Icons.warning_amber_rounded, const Color(0xFFFFF3E0));
      case ToastType.information:
        return (Icons.info_outline_rounded, const Color(0xFFFFF3E0));
      case ToastType.error:
        return (Icons.error_outline_rounded, const Color(0xFFFFF3E0));
      case ToastType.success:
        return (Icons.check_circle_outline, const Color(0xFFFFF3E0));
    }
  }

  static Color backGroundColor(ToastType type) {
    switch (type) {
      case ToastType.warning:
        return const Color(0xFFFFA726);
      case ToastType.information:
        return AppColors.primaryDark;
      case ToastType.error:
        return AppColors.accentLight;
      case ToastType.success:
        return AppColors.primaryLight;
    }
  }
}
