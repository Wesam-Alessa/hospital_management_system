import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/features/appointments/data/models/appointment_model.dart';
import 'package:hospital_management_system/features/appointments/data/services/appointment_service.dart';
import 'package:hospital_management_system/features/appointments/domain/cubits/appointment_cubit.dart';
import 'package:hospital_management_system/features/appointments/presentation/views/book_appointment_view.dart';

class AppointmentsView extends StatelessWidget {
  const AppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppointmentCubit(AppointmentService())..getPatientAppointments('1'),
      child: const AppointmentsViewBody(),
    );
  }
}

class AppointmentsViewBody extends StatelessWidget {
  const AppointmentsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
              onPressed: () {
               context.go('/patient-dashboard');
              },
              icon: Icon(Icons.arrow_back),
            ),
        title: const Text('المواعيد'),
        centerTitle: true,
      ),
      body: BlocBuilder<AppointmentCubit, AppointmentCubitState>(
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
            } else if (state.appointments == null || state.appointments!.isEmpty) {
              return const Center(
                child: Text('لا توجد مواعيد مسجلة'),
              );
            }

            return ListView.builder(
              itemCount: state.appointments!.length,
              itemBuilder: (context, index) {
                final appointment = state.appointments![index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(appointment.patientName),
                    subtitle: Text('${appointment.doctorName} - ${appointment.specialty}'),
                    trailing: Text(appointment.appointmentTime),
                    onTap: () {
                      // فتح تفاصيل الموعد
                      _showAppointmentDetails(context, appointment);
                    },
                  ),
                );
              },
            );
          },
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // فتح شاشة إضافة موعد جديد
          final cubit = context.read<AppointmentCubit>();
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const BookAppointmentView()),
          );

          // إذا تم العودة من صفحة الحجز مع تحديث، قم بتحديث قائمة المواعيد
          if (result == true) {
            cubit.getPatientAppointments('1');
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAppointmentDetails(BuildContext context, AppointmentModel appointment) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تفاصيل الموعد'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('المريض: ${appointment.patientName}'),
            const SizedBox(height: 8),
            Text('الطبيب: ${appointment.doctorName}'),
            const SizedBox(height: 8),
            Text('التخصص: ${appointment.specialty}'),
            const SizedBox(height: 8),
            Text('التاريخ: ${appointment.appointmentDate.toLocal().toString().split(' ')[0]}'),
            const SizedBox(height: 8),
            Text('الوقت: ${appointment.appointmentTime}'),
            const SizedBox(height: 8),
            Text('الحالة: ${_getStatusText(appointment.status)}'),
            const SizedBox(height: 8),
            Text('السبب: ${appointment.reason}'),
            if (appointment.notes != null) ...[
              const SizedBox(height: 8),
              Text('ملاحظات: ${appointment.notes}'),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
          if (appointment.status == 'pending') ...[
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _confirmAppointment(context, appointment.id);
              },
              child: const Text('تأكيد'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _cancelAppointment(context, appointment.id);
              },
              child: const Text('إلغاء'),
            ),
          ],
        ],
      ),
    );
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return 'قيد الانتظار';
      case 'confirmed':
        return 'مؤكد';
      case 'completed':
        return 'مكتمل';
      case 'cancelled':
        return 'ملغى';
      default:
        return status;
    }
  }

  void _confirmAppointment(BuildContext context, String appointmentId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الموعد'),
        content: const Text('هل أنت متأكد من تأكيد هذا الموعد؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AppointmentCubit>().confirmAppointment(appointmentId);
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }

  void _cancelAppointment(BuildContext context, String appointmentId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إلغاء الموعد'),
        content: const Text('هل أنت متأكد من إلغاء هذا الموعد؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AppointmentCubit>().cancelAppointment(appointmentId);
            },
            child: const Text('إلغاء'),
          ),
        ],
      ),
    );
  }
}
