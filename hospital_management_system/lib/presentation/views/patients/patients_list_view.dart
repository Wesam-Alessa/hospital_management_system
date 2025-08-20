import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/domain/cubits/patients_cubit.dart';

class PatientsListView extends StatelessWidget {
  const PatientsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة المرضى'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<PatientsCubit>().loadPatients();
            },
          ),
        ],
      ),
      body: BlocBuilder<PatientsCubit, PatientsCubitState>(
        builder: (context, state) {
          if (state.status == RequestStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == RequestStatus.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<PatientsCubit>().loadPatients();
                    },
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          } else if (state.patients.isEmpty) {
            return const Center(child: Text('لا توجد بيانات للعرض'));
          } else {
            return ListView.builder(
              itemCount: state.patients.length,
              itemBuilder: (context, index) {
                final patient = state.patients[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(patient.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('العمر: ${patient.age}'),
                        Text('الجنس: ${patient.gender}'),
                        Text('التشخيص: ${patient.diagnosis}'),
                        Text('تاريخ الإقامة: ${patient.admissionDate}'),
                      ],
                    ),
                    trailing: const Icon(Icons.person),
                    onTap: () {
                      // فتح تفاصيل المريض
                    },
                  ),
                );
              },
            );
          }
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
