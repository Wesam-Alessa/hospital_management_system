import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hospital_management_system/core/constants/app_constants.dart';

class AppUtils {
  // التحقق من حجم الشاشة
  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < AppConstants.mobileBreakpoint) {
      return DeviceType.mobile;
    } else if (width < AppConstants.tabletBreakpoint) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }

  // تنسيق التواريخ
  static String formatDate(DateTime date, {String? format}) {
    final dateFormat = format ?? 'yyyy-MM-dd';
    return DateFormat(dateFormat).format(date);
  }

  // تنسيق الأرقام
  static String formatNumber(num number, {String? format}) {
    final numberFormat = format ?? '#,###';
    return NumberFormat(numberFormat).format(number);
  }

  // عرض رسالة منبثقة
  static void showSnackBar(
    BuildContext context, {
    required String message,
    Color backgroundColor = Colors.red,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        duration: duration,
      ),
    );
  }

  // عرض مربع حوار تأكيد
  static Future<bool> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'تأكيد',
    String cancelText = 'إلغاء',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmText),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}

// أنواع الأجهزة
enum DeviceType { mobile, tablet, desktop }
