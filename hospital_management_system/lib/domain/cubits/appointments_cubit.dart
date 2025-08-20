import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

part 'appointments_cubit_state.dart';

class Appointment {
  final String id;
  final String patientId;
  final String patientName;
  final String doctorId;
  final String doctorName;
  final String specialty;
  final DateTime appointmentDate;
  final String appointmentTime;
  final String status;

  Appointment({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
  });

  Appointment copyWith({
    String? id,
    String? patientId,
    String? patientName,
    String? doctorId,
    String? doctorName,
    String? specialty,
    DateTime? appointmentDate,
    String? appointmentTime,
    String? status,
  }) {
    return Appointment(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      doctorId: doctorId ?? this.doctorId,
      doctorName: doctorName ?? this.doctorName,
      specialty: specialty ?? this.specialty,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      appointmentTime: appointmentTime ?? this.appointmentTime,
      status: status ?? this.status,
    );
  }
}

class AppointmentsCubit extends Cubit<AppointmentsCubitState> {
  AppointmentsCubit() : super(const AppointmentsCubitInitial());

  // تحميل قائمة المواعيد
  Future<void> loadAppointments() async {
    emit(const AppointmentsCubitState(
      status: RequestStatus.loading,
      appointments: [],
      message: 'جاري تحميل بيانات المواعيد...',
    ));

    try {
      // محاكاة عملية تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final mockAppointments = [
        Appointment(
          id: '1',
          patientId: '1',
          patientName: 'أحمد محمد علي',
          doctorId: '1',
          doctorName: 'د. أحمد محمد علي',
          specialty: 'طب عام',
          appointmentDate: DateTime.now().add(const Duration(days: 1)),
          appointmentTime: '10:00',
          status: 'مقرر',
        ),
        Appointment(
          id: '2',
          patientId: '2',
          patientName: 'فاطمة أحمد حسن',
          doctorId: '2',
          doctorName: 'د. فاطمة أحمد حسن',
          specialty: 'أطفال',
          appointmentDate: DateTime.now().add(const Duration(days: 2)),
          appointmentTime: '11:30',
          status: 'مقرر',
        ),
        Appointment(
          id: '3',
          patientId: '3',
          patientName: 'محمد سعيد عبد الله',
          doctorId: '3',
          doctorName: 'د. محمد سعيد عبد الله',
          specialty: 'جراحة عامة',
          appointmentDate: DateTime.now().subtract(const Duration(days: 1)),
          appointmentTime: '09:00',
          status: 'منتهي',
        ),
      ];

      emit(AppointmentsCubitState(
        status: RequestStatus.loaded,
        appointments: mockAppointments,
        message: 'تم تحميل بيانات المواعيد بنجاح',
      ));
    } catch (e) {
      emit(AppointmentsCubitState(
        status: RequestStatus.error,
        appointments: [],
        message: 'حدث خطأ أثناء تحميل بيانات المواعيد: ${e.toString()}',
      ));
    }
  }

  // حجز موعد جديد
  Future<void> bookAppointment(Appointment appointment) async {
    emit(const AppointmentsCubitState(
      status: RequestStatus.loading,
      appointments: [],
      message: 'جاري حجز موعد جديد...',
    ));

    try {
      // محاكاة عملية الحجز
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final newAppointment = Appointment(
        id: '${state.appointments.length + 1}',
        patientId: appointment.patientId,
        patientName: appointment.patientName,
        doctorId: appointment.doctorId,
        doctorName: appointment.doctorName,
        specialty: appointment.specialty,
        appointmentDate: appointment.appointmentDate,
        appointmentTime: appointment.appointmentTime,
        status: 'مقرر',
      );

      emit(AppointmentsCubitState(
        status: RequestStatus.loaded,
        appointments: [...state.appointments, newAppointment],
        message: 'تم حجز الموعد بنجاح',
      ));
    } catch (e) {
      emit(AppointmentsCubitState(
        status: RequestStatus.error,
        appointments: state.appointments,
        message: 'حدث خطأ أثناء حجز الموعد: ${e.toString()}',
      ));
    }
  }

  // تحديث حالة الموعد
  Future<void> updateAppointmentStatus(String appointmentId, String newStatus) async {
    emit(const AppointmentsCubitState(
      status: RequestStatus.loading,
      appointments: [],
      message: 'جاري تحديث حالة الموعد...',
    ));

    try {
      // محاكاة عملية التحديث
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedAppointments = state.appointments.map((appointment) {
        return appointment.id == appointmentId 
            ? appointment.copyWith(status: newStatus)
            : appointment;
      }).toList();

      emit(AppointmentsCubitState(
        status: RequestStatus.loaded,
        appointments: updatedAppointments,
        message: 'تم تحديث حالة الموعد بنجاح',
      ));
    } catch (e) {
      emit(AppointmentsCubitState(
        status: RequestStatus.error,
        appointments: state.appointments,
        message: 'حدث خطأ أثناء تحديث حالة الموعد: ${e.toString()}',
      ));
    }
  }

  // حذف موعد
  Future<void> cancelAppointment(String appointmentId) async {
    emit(const AppointmentsCubitState(
      status: RequestStatus.loading,
      appointments: [],
      message: 'جاري إلغاء الموعد...',
    ));

    try {
      // محاكاة عملية الإلغاء
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final filteredAppointments = state.appointments.where((appointment) => appointment.id != appointmentId).toList();

      emit(AppointmentsCubitState(
        status: RequestStatus.loaded,
        appointments: filteredAppointments,
        message: 'تم إلغاء الموعد بنجاح',
      ));
    } catch (e) {
      emit(AppointmentsCubitState(
        status: RequestStatus.error,
        appointments: state.appointments,
        message: 'حدث خطأ أثناء إلغاء الموعد: ${e.toString()}',
      ));
    }
  }
}
