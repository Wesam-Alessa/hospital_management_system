import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/widgets/custom_app_bar.dart';
import 'package:hospital_management_system/core/widgets/custom_bottom_nav_bar.dart';
import 'package:hospital_management_system/core/widgets/custom_stat_card.dart';
import 'package:hospital_management_system/core/widgets/custom_list_tile.dart';
import 'package:hospital_management_system/core/widgets/custom_loading_indicator.dart';
import 'package:hospital_management_system/domain/cubits/auth_cubit.dart';
class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int _currentIndex = 0;
  String _userName = '';
  String _userRole = '';

  @override
  void initState() {
    super.initState();
    _getUserInfo();
  }

  void _getUserInfo() {
    final authState = context.read<AuthCubit>().state;
    if (authState.isAuthenticated) {
      setState(() {
        _userName = 'مستخدم'; // يمكن تخزين اسم المستخدم في AuthCubit لاحقاً
        _userRole = 'admin'; // يمكن تخزين دور المستخدم في AuthCubit لاحقاً
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: _userName,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthCubit>().logout();
              context.go('/login');
            },
          ),
        ],
      ),
      body: BlocBuilder<AuthCubit, AuthCubitState>(
        builder: (context, state) {
          if (state.isAuthenticated) {
            return _buildDashboardContent(_userRole);
          }
          return const Center(
            child: CustomLoadingIndicator(),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          const CustomBottomNavItem(
            icon: Icons.home,
            label: 'الرئيسية',
            color: AppThemes.primaryColor,
          ),
          const CustomBottomNavItem(
            icon: Icons.calendar_today,
            label: 'المواعيد',
            color: AppThemes.primaryColor,
          ),
          const CustomBottomNavItem(
            icon: Icons.person,
            label: 'حسابي',
            color: AppThemes.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardContent(String role) {
    switch (role) {
      case 'admin':
        return _buildAdminDashboard();
      case 'doctor':
        return _buildDoctorDashboard();
      case 'patient':
        return _buildPatientDashboard();
      default:
        return _buildPatientDashboard();
    }
  }

  Widget _buildAdminDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'لوحة التحكم الإدارية',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'مرحباً بك في لوحة التحكم',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              CustomStatCard(
                title: 'إجمالي المرضى',
                value: '128',
                icon: Icons.people,
                color: AppThemes.primaryColor,
                onTap: () {
                  context.go('/dashboard/patients');
                },
              ),
              CustomStatCard(
                title: 'إجمالي الأطباء',
                value: '24',
                icon: Icons.medical_services,
                color: AppThemes.successColor,
                onTap: () {
                  context.go('/dashboard/doctors');
                },
              ),
              CustomStatCard(
                title: 'إجمالي الغرف',
                value: '56',
                icon: Icons.room,
                color: AppThemes.warningColor,
                onTap: () {
                  context.go('/dashboard/rooms');
                },
              ),
              CustomStatCard(
                title: 'الموعد القادم',
                value: '3',
                icon: Icons.event,
                color: AppThemes.secondaryColor,
                onTap: () {
                  context.go('/dashboard/appointments');
                },
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            'الإعدادات السريعة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          CustomListTile(
            title: 'إدارة المستخدمين',
            subtitle: 'إضافة أو تعديل أو حذف المستخدمين',
            leadingIcon: Icons.people,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/admin/users');
            },
          ),
          CustomListTile(
            title: 'إدارة الغرف',
            subtitle: 'إدارة الغرف والمستشفيات',
            leadingIcon: Icons.room,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/admin/rooms');
            },
          ),
          CustomListTile(
            title: 'إدارة الموارد',
            subtitle: 'إدارة الأجهزة والمعدات',
            leadingIcon: Icons.inventory_2,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/admin/resources');
            },
          ),
          CustomListTile(
            title: 'الإعدادات العامة',
            subtitle: 'إعدادات النظام العامة',
            leadingIcon: Icons.settings,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/profile');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'لوحة الطبيب',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'مرحباً بك في لوحة التحكم الخاصة بك',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              CustomStatCard(
                title: 'مواعيد اليوم',
                value: '8',
                icon: Icons.event,
                color: AppThemes.primaryColor,
                onTap: () {
                  context.go('/dashboard/doctor/appointments');
                },
              ),
              CustomStatCard(
                title: 'مرضى اليوم',
                value: '12',
                icon: Icons.people,
                color: AppThemes.successColor,
                onTap: () {
                  context.go('/dashboard/patients');
                },
              ),
              CustomStatCard(
                title: 'عمليات جراحية',
                value: '2',
                icon: Icons.medical_services,
                color: AppThemes.warningColor,
                onTap: () {
                  context.go('/medical-records');
                },
              ),
              CustomStatCard(
                title: 'الرسائل',
                value: '5',
                icon: Icons.message,
                color: AppThemes.secondaryColor,
                onTap: () {
                  context.go('/dashboard/doctor/messages');
                },
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            'الإعدادات السريعة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          CustomListTile(
            title: 'المواعيد',
            subtitle: 'عرض وإدارة المواعيد',
            leadingIcon: Icons.calendar_today,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/doctor/appointments');
            },
          ),
          CustomListTile(
            title: 'المرضى',
            subtitle: 'عرض قائمة المرضى',
            leadingIcon: Icons.people,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/doctor/patients');
            },
          ),
          CustomListTile(
            title: 'السجلات الطبية',
            subtitle: 'إدارة السجلات الطبية',
            leadingIcon: Icons.description,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/doctor/medical-records');
            },
          ),
          CustomListTile(
            title: 'ملفي الشخصي',
            subtitle: 'عرض وتعديل الملف الشخصي',
            leadingIcon: Icons.person,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/profile');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPatientDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'لوحة المريض',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'مرحباً بك في لوحة التحكم الخاصة بك',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              CustomStatCard(
                title: 'المواعيد القادمة',
                value: '2',
                icon: Icons.event,
                color: AppThemes.primaryColor,
                onTap: () {
                  context.go('/dashboard/patient/appointments');
                },
              ),
              CustomStatCard(
                title: 'السجلات الطبية',
                value: '15',
                icon: Icons.description,
                color: AppThemes.successColor,
                onTap: () {
                  context.go('/medical-records');
                },
              ),
              CustomStatCard(
                title: 'الفواتير',
                value: '5',
                icon: Icons.receipt,
                color: AppThemes.warningColor,
                onTap: () {
                  context.go('/billing');
                },
              ),
              CustomStatCard(
                title: 'الرسائل',
                value: '3',
                icon: Icons.message,
                color: AppThemes.secondaryColor,
                onTap: () {
                  context.go('/messages');
                },
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            'الإعدادات السريعة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          CustomListTile(
            title: 'حجز موعد',
            subtitle: 'حجز موعد جديد مع الطبيب',
            leadingIcon: Icons.calendar_today,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/patient/appointments');
            },
          ),
          CustomListTile(
            title: 'السجلات الطبية',
            subtitle: 'عرض السجلات الطبية',
            leadingIcon: Icons.description,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/patient/medical-records');
            },
          ),
          CustomListTile(
            title: 'الدفاتر المالية',
            subtitle: 'عرض الفواتير المدفوعة',
            leadingIcon: Icons.receipt,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/billing');
            },
          ),
          CustomListTile(
            title: 'ملفي الشخصي',
            subtitle: 'عرض وتعديل الملف الشخصي',
            leadingIcon: Icons.person,
            trailingIcon: Icons.chevron_right,
            onTap: () {
              context.go('/dashboard/profile');
            },
          ),
        ],
      ),
    );
  }
}
