// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/domain/cubits/auth_cubit.dart';

class DoctorDashboardView extends StatelessWidget {
  const DoctorDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة الطبيب'),
        centerTitle: true,
        actions: [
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
          final user = state.user;

          if (user == null) {
            return const Center(child: Text('لم يتم العثور على بيانات المستخدم'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // معلومات الطبيب
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'معلوماتي الشخصية',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildInfoRow('الاسم:', user.name),
                        _buildInfoRow('البريد الإلكتروني:', user.email),
                        if (user.phone != null) _buildInfoRow('رقم الهاتف:', user.phone!),
                        _buildInfoRow('النوع:',"طبيب")
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // الخيارات المتاحة للطبيب
                const Text(
                  'الخدمات المتاحة',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.calendar_today,
                  title: 'مواعيد اليوم',
                  subtitle: 'عرض مواعيدك اليوم',
                  onTap: () {
                    // سيتم إضافة التنقل لصفحة المواعيد لاحقاً
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم إضافة هذه الميزة قريباً'),
                        backgroundColor: AppThemes.primaryColor,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.medical_information,
                  title: 'سجلات المرضى',
                  subtitle: 'عرض سجلات المرضى الموكلين',
                  onTap: () {
                    // سيتم إضافة التنقل لصفحة السجلات الطبية لاحقاً
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم إضافة هذه الميزة قريباً'),
                        backgroundColor: AppThemes.primaryColor,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.edit_note,
                  title: 'وصفات طبية',
                  subtitle: 'إنشاء وإدارة الوصفات الطبية',
                  onTap: () {
                    // سيتم إضافة التنقل لصفحة الوصفات الطبية لاحقاً
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم إضافة هذه الميزة قريباً'),
                        backgroundColor: AppThemes.primaryColor,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.calendar_month,
                  title: 'إدارة الجدول الزمني',
                  subtitle: 'تعديل مواعيد العمل',
                  onTap: () {
                    // سيتم إضافة التنقل لصفحة إدارة الجدول الزمني لاحقاً
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم إضافة هذه الميزة قريباً'),
                        backgroundColor: AppThemes.primaryColor,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon:Icons.analytics,
                  title: 'إحصائيات المرضى',
                  subtitle: 'عرض إحصائيات المرضى',
                  onTap: () {
                    // سيتم إضافة التنقل لصفحة الإحصائيات لاحقاً
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم إضافة هذه الميزة قريباً'),
                        backgroundColor: AppThemes.primaryColor,
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppThemes.primaryColor,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppThemes.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: AppThemes.primaryColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: AppThemes.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
