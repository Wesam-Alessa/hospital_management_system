import 'package:flutter/material.dart';
import 'package:hospital_management_system/app.dart';
import 'package:hospital_management_system/core/di/injection.dart';

// دعم الويب
//import 'package:flutter/foundation.dart' show kIsWeb;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة نظام حقن التبعية
  await setupInjection();

  runApp(const HospitalManagementApp());
}
