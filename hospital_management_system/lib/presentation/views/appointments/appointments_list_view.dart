import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/domain/cubits/appointments_cubit.dart';

class AppointmentsListView extends StatelessWidget {
  const AppointmentsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة المواعيد'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<AppointmentsCubit>().loadAppointments();
            },
          ),
        ],
      ),
      body: BlocBuilder<AppointmentsCubit, AppointmentsCubitState>(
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
                      context.read<AppointmentsCubit>().loadAppointments();
                    },
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          } else if (state.appointments.isEmpty) {
            return const Center(child: Text('لا توجد بيانات للعرض'));
          } else {
            return ListView.builder(
              itemCount: state.appointments.length,
              itemBuilder: (context, index) {
                final appointment = state.appointments[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(appointment.patientName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('الطبيب: ${appointment.doctorName}'),
                        Text('التخصص: ${appointment.specialty}'),
                        Text('التاريخ: ${appointment.appointmentDate.toLocal().toString().split(' ')[0]}'),
                        Text('الوقت: ${appointment.appointmentTime}'),
                        Text('الحالة: ${appointment.status}'),
                      ],
                    ),
                    trailing: Icon(
                      appointment.status == 'مقرر' ? Icons.event_available : Icons.event_busy,
                      color: appointment.status == 'مقرر' ? Colors.green : Colors.red,
                    ),
                    onTap: () {
                      // فتح تفاصيل الموعد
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
          // فتح شاشة حجز موعد جديد
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
