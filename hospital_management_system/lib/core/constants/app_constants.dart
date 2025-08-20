import 'package:flutter/material.dart';

class AppConstants {
  // الألوان الرئيسية للتطبيق
  static const primaryColor = Color(0xFF1976D2);
  static const secondaryColor = Color(0xFF4CAF50);
  static const accentColor = Color(0xFFFFC107);
  static const backgroundColor = Color(0xFFF5F5F5);
  static const errorColor = Color(0xFFf44336);

  // نصوص ثابتة
  static const appTitle = 'نظام إدارة المستشفيات';
  static const loginTitle = 'تسجيل الدخول';
  static const registerTitle = 'إنشاء حساب جديد';

  // نقاط التوقف للشاشات (Breakpoints)
  static const mobileBreakpoint = 768.0;
  static const tabletBreakpoint = 1024.0;

  // مسارات التطبيق
  static const loginRoute = '/login';
  static const registerRoute = '/register';
  static const dashboardRoute = '/dashboard';

  // رسائل الخطأ
  static const networkErrorMessage = 'خطأ في الاتصال بالشبكة';
  static const generalErrorMessage = 'حدث خطأ غير متوقع';
}
