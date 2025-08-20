import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hospital_management_system/features/auth/presentation/views/login_view.dart';
import 'package:hospital_management_system/features/auth/presentation/views/register_view.dart';
import 'package:hospital_management_system/features/dashboard/presentation/views/dashboard_view.dart';
import 'package:hospital_management_system/features/appointments/presentation/views/appointments_view.dart';
import 'package:hospital_management_system/features/appointments/presentation/views/book_appointment_view.dart';
import 'package:hospital_management_system/features/patients/presentation/views/patients_view.dart';
import 'package:hospital_management_system/features/medical_records/presentation/views/medical_records_view.dart';
import 'package:hospital_management_system/features/admin/presentation/views/admin_dashboard_view.dart';
import 'package:hospital_management_system/features/admin/presentation/views/rooms_management_view.dart';
import 'package:hospital_management_system/features/admin/presentation/views/resources_management_view.dart';
import 'package:hospital_management_system/features/admin/presentation/views/users_management_view.dart';
import 'package:hospital_management_system/features/billing/presentation/views/billing_view.dart';
import 'package:hospital_management_system/features/profile/presentation/views/profile_view.dart';
import 'package:hospital_management_system/presentation/views/doctors/doctors_view.dart';
import 'package:hospital_management_system/features/patients/presentation/views/patient_dashboard_view.dart';
import 'package:hospital_management_system/features/doctors/presentation/views/doctor_dashboard_view.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterView(),
      ),
      GoRoute(
        path: '/patient-dashboard',
        name: 'patient-dashboard',
        builder: (context, state) => const PatientDashboardView(),
      ),
      GoRoute(
        path: '/doctor-dashboard',
        name: 'doctor-dashboard',
        builder: (context, state) => const DoctorDashboardView(),
      ),
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const DashboardView(),
        routes: [
          // مسارات المريض
          GoRoute(
            path: 'patient/appointments',
            name: 'patient-appointments',
            builder: (context, state) => const AppointmentsView(),
          ),
          GoRoute(
            path: 'patient/book-appointment',
            name: 'patient-book-appointment',
            builder: (context, state) => const BookAppointmentView(),
          ),
          GoRoute(
            path: 'patient/medical-records',
            name: 'patient-medical-records',
            builder: (context, state) => const MedicalRecordsView(),
          ),

          // مسارات الطبيب
          GoRoute(
            path: 'doctor/appointments',
            name: 'doctor-appointments',
            builder: (context, state) => const AppointmentsView(),
          ),
          GoRoute(
            path: 'doctor/book-appointment',
            name: 'doctor-book-appointment',
            builder: (context, state) => const BookAppointmentView(),
          ),
          GoRoute(
            path: 'patients',
            name: 'patients',
            builder: (context, state) => const PatientsView(),
          ),
          GoRoute(
            path: 'doctors',
            name: 'doctors',
            builder: (context, state) => const DoctorsView(),
          ),
          GoRoute(
            path: 'rooms',
            name: 'rooms',
            builder: (context, state) => const RoomsManagementView(),
          ),
          GoRoute(
            path: 'appointments',
            name: 'appointments',
            builder: (context, state) => const AppointmentsView(),
          ),
          GoRoute(
            path: 'messages',
            name: 'messages',
            builder: (context, state) => const MedicalRecordsView(),
          ),
          GoRoute(
            path: 'doctor/medical-records',
            name: 'doctor-medical-records',
            builder: (context, state) => const MedicalRecordsView(),
          ),

          // مسارات الإداري
          GoRoute(
            path: 'admin/dashboard',
            name: 'admin-dashboard',
            builder: (context, state) => const AdminDashboardView(),
          ),
          GoRoute(
            path: 'admin/rooms',
            name: 'admin-rooms',
            builder: (context, state) => const RoomsManagementView(),
          ),
          GoRoute(
            path: 'admin/resources',
            name: 'admin-resources',
            builder: (context, state) => const ResourcesManagementView(),
          ),
          GoRoute(
            path: 'admin/users',
            name: 'admin-users',
            builder: (context, state) => const UsersManagementView(),
          ),

          // مسارات الفوترة
          GoRoute(
            path: 'billing',
            name: 'billing',
            builder: (context, state) => const BillingView(),
          ),

          // ملف التعريف
          GoRoute(
            path: 'profile',
            name: 'profile',
            builder: (context, state) => const ProfileView(),
          ),
        ],
      ),
    ],
    errorBuilder:
        (context, state) => Scaffold(
          // appBar: AppBar(
          //   leading: IconButton(
          //     onPressed: () {
          //       context.go("/dashboard");
          //     },
          //     icon: Icon(Icons.arrow_back),
          //   ),
          //   title: Text('Error'),
          // ),
          body: Center(
            child: Text('الصفحة غير موجودة: ${state.uri.toString()}'),
          ),
        ),
  );
}
