import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/domain/cubits/billing_cubit.dart';

class BillingView extends StatelessWidget {
  const BillingView({super.key});

  @override
  Widget build(BuildContext context) {
    // تحميل الفواتير عند فتح الصفحة
    context.read<BillingCubit>().loadBills();

    return Scaffold(
      appBar: AppBar(
        title: const Text('الفواتير'),
        centerTitle: true,
      ),
      body: BlocBuilder<BillingCubit, BillingCubitState>(
        builder: (context, state) {
          if (state is BillingCubitLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is BillingCubitError) {
            return Center(
              child: Text(
                'حدث خطأ: ${state.message}',
                style: const TextStyle(color: AppThemes.errorColor),
              ),
            );
          } else if (state is BillingCubitLoaded) {
            if (state.bills.isEmpty) {
              return const Center(
                child: Text('لا توجد فواتير مسجلة'),
              );
            }

            return ListView.builder(
              itemCount: state.bills.length,
              itemBuilder: (context, index) {
                final bill = state.bills[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text('فاتورة رقم: ${bill['id']}'),
                    subtitle: Text('المريض: ${bill['patientName']} - التاريخ: ${bill['date']}'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'الإجمالي: \$${bill['amount']}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          bill['status'],
                          style: TextStyle(
                            color: bill['status'] == 'مدفوعة' ? AppThemes.successColor : AppThemes.warningColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      // فتح تفاصيل الفاتورة
                    },
                  ),
                );
              },
            );
          }

          return const Center(
            child: Text('لا توجد فواتير مسجلة'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // فتح شاشة إنشاء فاتورة جديدة
        },
        child: const Icon(Icons.receipt),
      ),
    );
  }
}
