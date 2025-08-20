import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/domain/cubits/medical_records_cubit.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

class MedicalRecordsView extends StatelessWidget {
  const MedicalRecordsView({super.key});

  @override
  Widget build(BuildContext context) {
    // تحميل السجلات الطبية عند فتح الصفحة
    context.read<MedicalRecordsCubit>().loadMedicalRecords();

    return Scaffold(
      appBar: AppBar(
        title: const Text('السجلات الطبية'),
        centerTitle: true,
      ),
      body: BlocBuilder<MedicalRecordsCubit, MedicalRecordsCubitState>(
        builder: (context, state) {
          if (state.status == RequestStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == RequestStatus.error) {
            return Center(
              child: Text(
                'حدث خطأ: ${state.message}',
                style: const TextStyle(color: AppThemes.errorColor),
              ),
            );
          } else if (state.records.isEmpty) {
            return const Center(
              child: Text('لا توجد سجلات طبية مسجلة'),
            );
          }

          return ListView.builder(
            itemCount: state.records.length,
            itemBuilder: (context, index) {
              final record = state.records[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(record['patientName'] ?? 'غير محدد'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('التشخيص: ${record['diagnosis'] ?? 'غير محدد'}'),
                      Text('الطبيب: ${record['doctor'] ?? 'غير محدد'}'),
                    ],
                  ),
                  trailing: Text(record['date'] ?? 'غير محدد'),
                  onTap: () {
                    // فتح تفاصيل السجل الطبي
                    _showRecordDetails(context, record);
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // فتح شاشة إضافة سجل طبي جديد
          _showAddRecordDialog(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showRecordDetails(BuildContext context, Map<String, dynamic> record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تفاصيل السجل الطبي'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('المريض: ${record['patientName'] ?? 'غير محدد'}'),
            const SizedBox(height: 8),
            Text('التشخيص: ${record['diagnosis'] ?? 'غير محدد'}'),
            const SizedBox(height: 8),
            Text('الطبيب: ${record['doctor'] ?? 'غير محدد'}'),
            const SizedBox(height: 8),
            Text('العلاج: ${record['treatment'] ?? 'غير محدد'}'),
            const SizedBox(height: 8),
            Text('التاريخ: ${record['date'] ?? 'غير محدد'}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showAddRecordDialog(BuildContext context) {
    final patientNameController = TextEditingController();
    final diagnosisController = TextEditingController();
    final doctorController = TextEditingController();
    final treatmentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إضافة سجل طبي جديد'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: patientNameController,
                decoration: const InputDecoration(labelText: 'اسم المريض'),
              ),
              TextField(
                controller: diagnosisController,
                decoration: const InputDecoration(labelText: 'التشخيص'),
              ),
              TextField(
                controller: doctorController,
                decoration: const InputDecoration(labelText: 'اسم الطبيب'),
              ),
              TextField(
                controller: treatmentController,
                decoration: const InputDecoration(labelText: 'العلاج'),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (patientNameController.text.isNotEmpty &&
                  diagnosisController.text.isNotEmpty &&
                  doctorController.text.isNotEmpty &&
                  treatmentController.text.isNotEmpty) {
                context.read<MedicalRecordsCubit>().addMedicalRecord(
                  patientName: patientNameController.text,
                  diagnosis: diagnosisController.text,
                  doctor: doctorController.text,
                  treatment: treatmentController.text,
                );
                Navigator.of(context).pop();
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }
}
