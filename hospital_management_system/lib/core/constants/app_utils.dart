import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppUtils {
  // الدعم متعدد اللغات
  static const List<Locale> supportedLocales = [
    Locale('ar', 'SA'),
    Locale('en', 'US'),
  ];

  static const LocalizationsDelegate<dynamic> materialLocalizationsDelegate = GlobalMaterialLocalizations.delegate;
  static const LocalizationsDelegate<dynamic> widgetsLocalizationsDelegate = GlobalWidgetsLocalizations.delegate;
  static const LocalizationsDelegate<dynamic> cupertinoLocalizationsDelegate = GlobalCupertinoLocalizations.delegate;

  static const List<LocalizationsDelegate<dynamic>> allLocalizationsDelegates = [
    materialLocalizationsDelegate,
    widgetsLocalizationsDelegate,
    cupertinoLocalizationsDelegate,
  ];

  // دعم ترجمة النصوص
  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Hospital Management System',
      'login': 'Login',
      'register': 'Register',
      'logout': 'Logout',
      'email': 'Email',
      'password': 'Password',
      'name': 'Name',
      'phone': 'Phone',
      'save': 'Save',
      'cancel': 'Cancel',
      'loading': 'Loading...',
      'error_occurred': 'An error occurred',
      'network_error': 'Network error',
      'general_error': 'An unexpected error occurred',
    },
    'ar': {
      'app_title': 'نظام إدارة المستشفيات',
      'login': 'تسجيل الدخول',
      'register': 'إنشاء حساب جديد',
      'logout': 'تسجيل الخروج',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'name': 'الاسم',
      'phone': 'رقم الهاتف',
      'save': 'حفظ',
      'cancel': 'إلغاء',
      'loading': 'جاري التحميل...',
      'error_occurred': 'حدث خطأ',
      'network_error': 'خطأ في الاتصال بالشبكة',
      'general_error': 'حدث خطأ غير متوقع',
    },
  };

  static String translate(String key, [Locale? locale]) {
    final languageCode = locale?.languageCode ?? 'ar';
    return _localizedValues[languageCode]?[key] ?? key;
  }

  // دعم الخط العربي
  static const arabicFontFamily = 'Tajawal';
  static const englishFontFamily = 'Roboto';

  // دوال مساعدة عامة
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  static String formatPhoneNumber(String phoneNumber) {
    if (phoneNumber.length == 10) {
      return '+966 ${phoneNumber.substring(0, 3)} ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
    }
    return phoneNumber;
  }

  static String formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  static String formatTime(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  static DateTime? parseDate(String dateString) {
    try {
      final parts = dateString.split('-');
      if (parts.length == 3) {
        final year = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final day = int.parse(parts[2]);
        return DateTime(year, month, day);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static TimeOfDay? parseTime(String timeString) {
    try {
      final parts = timeString.split(':');
      if (parts.length == 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);
        return TimeOfDay(hour: hour, minute: minute);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static bool validateEmail(String email) {
    const pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    final regex = RegExp(pattern);
    return regex.hasMatch(email);
  }

  static bool validatePassword(String password) {
    return password.length >= 6;
  }

  static bool validatePhoneNumber(String phoneNumber) {
    const pattern = r'^[0-9]{10}$';
    final regex = RegExp(pattern);
    return regex.hasMatch(phoneNumber);
  }

  static bool validateNationalId(String nationalId) {
    const pattern = r'^[0-9]{10}$';
    final regex = RegExp(pattern);
    return regex.hasMatch(nationalId);
  }

  static bool validateAge(String age) {
    try {
      final ageInt = int.parse(age);
      return ageInt > 0 && ageInt < 150;
    } catch (e) {
      return false;
    }
  }

  static String? validateRequired(String? value, String errorMessage) {
    if (value == null || value.trim().isEmpty) {
      return errorMessage;
    }
    return null;
  }

  static String? validateEmailField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }
    if (!validateEmail(value)) {
      return 'صيغة البريد الإلكتروني غير صحيحة';
    }
    return null;
  }

  static String? validatePasswordField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    if (!validatePassword(value)) {
      return 'كلمة المرور يجب أن تكون على الأقل 6 أحرف';
    }
    return null;
  }

  static String? validatePhoneField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    if (!validatePhoneNumber(value)) {
      return 'رقم الهاتف غير صحيح';
    }
    return null;
  }

  static String? validateNationalIdField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الرقم الوطني مطلوب';
    }
    if (!validateNationalId(value)) {
      return 'الرقم الوطني غير صحيح';
    }
    return null;
  }

  static String? validateAgeField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'العمر مطلوب';
    }
    if (!validateAge(value)) {
      return 'العمر غير صحيح';
    }
    return null;
  }

  // دوال مساعدة للواجهات
  static Widget buildLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  static Widget buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  static Widget buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(fontSize: 16, color: Colors.red),
          ),
        ],
      ),
    );
  }

  static Widget buildSuccessState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, size: 64, color: Colors.green),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(fontSize: 16, color: Colors.green),
          ),
        ],
      ),
    );
  }

  // دوال مساعدة للشبكة
  static const String baseUrl = 'https://api.hospital-management.com';
  static const String apiVersion = 'v1';

  static String getApiUrl(String endpoint) {
    return '$baseUrl/$apiVersion$endpoint';
  }

  // دوال مساعدة للتخزين
  static const String userKey = 'user';
  static const String tokenKey = 'token';
  static const String languageKey = 'language';
  static const String themeKey = 'theme';
  static const String notificationsEnabledKey = 'notifications_enabled';
  static const String lastSyncKey = 'last_sync';

  // دوال مساعدة للإشعارات
  static const String notificationChannelId = 'hospital_management';
  static const String notificationChannelName = 'نظام إدارة المستشفيات';
  static const String notificationChannelDescription = 'الإشعارات من نظام إدارة المستشفيات';

  // دوال مساعدة للموارد
  static const String assetsPath = 'assets';
  static const String imagesPath = '$assetsPath/images';
  static const String iconsPath = '$assetsPath/icons';
  static const String fontsPath = '$assetsPath/fonts';
}
