import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/domain/cubits/doctors_cubit.dart';

class DoctorsListView extends StatelessWidget {
  const DoctorsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة الأطباء'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DoctorsCubit>().loadDoctors();
            },
          ),
        ],
      ),
      body: BlocBuilder<DoctorsCubit, DoctorsCubitState>(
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
                      context.read<DoctorsCubit>().loadDoctors();
                    },
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          } else if (state.doctors.isEmpty) {
            return const Center(child: Text('لا توجد بيانات للعرض'));
          } else {
            return ListView.builder(
              itemCount: state.doctors.length,
              itemBuilder: (context, index) {
                final doctor = state.doctors[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(doctor.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('التخصص: ${doctor.specialty}'),
                        Text('خبرة: ${doctor.experience}'),
                        Text('رقم التواصل: ${doctor.contactNumber}'),
                        const SizedBox(height: 8),
                        const Text('الأوقات المتاحة:'),
                        ...doctor.availableTimes.map((time) => Text('• $time')),
                      ],
                    ),
                    trailing: const Icon(Icons.person),
                    onTap: () {
                      // فتح تفاصيل الطبيب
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
          // فتح شاشة إضافة طبيب جديد
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
