// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/domain/cubits/auth_cubit.dart';

class PatientDashboardView extends StatelessWidget {
  const PatientDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة المريض'),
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
                // معلومات المريض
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
                        _buildInfoRow('النوع:', user.role == 'patient' ? 'مريض' : 'غير معروف'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // الخيارات المتاحة للمريض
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
                  title: 'حجوزات المواعيد',
                  subtitle: 'عرض وحجز مواعيد جديدة',
                  onTap: () {
                    // التنقل لصفحة حجوزات المواعيد
                    context.go('/dashboard/patient/appointments');
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.add_circle,
                  title: 'حجز موعد جديد',
                  subtitle: 'احجز موعداً جديداً مع الطبيب',
                  onTap: () {
                    // التنقل لصفحة حجز موعد جديد
                    context.go('/dashboard/patient/book-appointment');
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.medical_information,
                  title: 'سجل طبي',
                  subtitle: 'عرض تاريخك الطبي',
                  onTap: () {
                    // التنقل لصفحة السجل الطبي
                    context.go('/dashboard/patient/medical-records');
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.receipt_long,
                  title: 'الفواتير',
                  subtitle: 'عرض الفواتير المدفوعة وغير المدفوعة',
                  onTap: () {
                    // التنقل لصفحة الفواتير
                    context.go('/dashboard/billing');
                  },
                ),
                const SizedBox(height: 16),

                _buildServiceCard(
                  icon: Icons.person_search,
                  title: 'البحث عن أطباء',
                  subtitle: 'استكشف قائمة الأطباء المتاحة',
                  onTap: () {
                    // التنقل لصفحة الأطباء
                    context.go('/dashboard/doctors');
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
