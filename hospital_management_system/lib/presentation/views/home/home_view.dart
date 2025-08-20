import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/domain/cubits/app_cubit.dart';
import 'package:hospital_management_system/domain/cubits/auth_cubit.dart';
import 'package:hospital_management_system/domain/cubits/navigation_cubit.dart';
import 'package:hospital_management_system/presentation/views/patients/patients_list_view.dart';
import 'package:hospital_management_system/presentation/views/doctors/doctors_list_view.dart';
import 'package:hospital_management_system/presentation/views/appointments/appointments_list_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('نظام إدارة المستشفيات'),
        actions: [
          // زر الإعدادات
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              context.read<NavigationCubit>().goToSettings();
            },
          ),
          // زر تسجيل الخروج
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('تأكيد تسجيل الخروج'),
                  content: const Text('هل أنت متأكد من رغبتك في تسجيل الخروج؟'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('إلغاء'),
                    ),
                    TextButton(
                      onPressed: () {
                        context.read<AuthCubit>().logout();
                        context.read<NavigationCubit>().goToLogin();
                      },
                      child: const Text('تسجيل الخروج'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'قائمة النظام',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('الرئيسية'),
              onTap: () {
                context.read<NavigationCubit>().goToHome();
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('قائمة المرضى'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PatientsListView()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('قائمة الأطباء'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DoctorsListView()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.event),
              title: const Text('قائمة المواعيد'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AppointmentsListView()),
                );
              },
            ),
          ],
        ),
      ),
      body: BlocBuilder<AppCubit, AppCubitState>(
        builder: (context, state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'مرحباً بك في نظام إدارة المستشفيات',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Card(
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        'نظام متكامل لإدارة المستشفيات',
                        style: TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'يمكنك من خلال هذا النظام إدارة:',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      _buildFeatureItem(Icons.person, 'قائمة المرضى'),
                      _buildFeatureItem(Icons.people, 'قائمة الأطباء'),
                      _buildFeatureItem(Icons.event, 'قائمة المواعيد'),
                      _buildFeatureItem(Icons.settings, 'الإعدادات'),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }
}
