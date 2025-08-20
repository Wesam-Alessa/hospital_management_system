import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/domain/cubits/patients_cubit.dart';

class PatientsView extends StatelessWidget {
  const PatientsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المرضى'),
        centerTitle: true,
      ),
      body: BlocBuilder<PatientsCubit, PatientsCubitState>(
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
          } else if (state.patients.isEmpty) {
            return const Center(
              child: Text('لا يوجد مرضى مسجلين'),
            );
          }

          return ListView.builder(
            itemCount: state.patients.length,
            itemBuilder: (context, index) {
              final patient = state.patients[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text(patient.name),
                  subtitle: Text(patient.email),
                  trailing: Text(patient.age.toString()),
                  onTap: () {
                    // فتح تفاصيل المريض
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // فتح شاشة إضافة مريض جديد
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
