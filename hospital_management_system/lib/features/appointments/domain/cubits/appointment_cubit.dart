import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/features/appointments/data/services/appointment_service.dart';
import 'package:hospital_management_system/features/appointments/data/models/appointment_model.dart';

part 'appointment_cubit_state.dart';

class AppointmentCubit extends Cubit<AppointmentCubitState> {
  final AppointmentService _appointmentService;

  AppointmentCubit(this._appointmentService) : super(const AppointmentCubitInitial());

  // الحصول على مواعيد المريض
  Future<void> getPatientAppointments(String patientId) async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري تحميل المواعيد...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم جلب البيانات من الخادم
      await Future.delayed(const Duration(milliseconds: 500));

      final appointments = _appointmentService.getPatientAppointments(patientId);

      emit(AppointmentCubitState(
        status: RequestStatus.loaded,
        message: 'تم تحميل المواعيد بنجاح',
        appointments: appointments,
      ));
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء تحميل المواعيد: ${e.toString()}',
      ));
    }
  }

  // الحصول على مواعيد الطبيب
  Future<void> getDoctorAppointments(String doctorId) async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري تحميل المواعيد...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم جلب البيانات من الخادم
      await Future.delayed(const Duration(milliseconds: 500));

      final appointments = _appointmentService.getDoctorAppointments(doctorId);

      emit(AppointmentCubitState(
        status: RequestStatus.loaded,
        message: 'تم تحميل المواعيد بنجاح',
        appointments: appointments,
      ));
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء تحميل المواعيد: ${e.toString()}',
      ));
    }
  }

  // حجز موعد جديد
  Future<void> bookAppointment({
    required String patientId,
    required String patientName,
    required String doctorId,
    required String doctorName,
    required String specialty,
    required DateTime appointmentDate,
    required String appointmentTime,
    required String reason,
  }) async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري حجز الموعد...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم إرسال البيانات إلى الخادم
      await Future.delayed(const Duration(milliseconds: 1000));

      final appointment = _appointmentService.bookAppointment(
        patientId: patientId,
        patientName: patientName,
        doctorId: doctorId,
        doctorName: doctorName,
        specialty: specialty,
        appointmentDate: appointmentDate,
        appointmentTime: appointmentTime,
        reason: reason,
      );

      // إضافة الموعد الجديد إلى القائمة الحالية
      final currentAppointments = state.appointments ?? [];
      currentAppointments.add(appointment);

      emit(AppointmentCubitState(
        status: RequestStatus.loaded,
        message: 'تم حجز الموعد بنجاح',
        appointments: currentAppointments,
        bookedAppointment: appointment,
      ));
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء حجز الموعد: ${e.toString()}',
      ));
    }
  }

  // تأكيد موعد
  Future<void> confirmAppointment(String appointmentId) async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري تأكيد الموعد...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم إرسال البيانات إلى الخادم
      await Future.delayed(const Duration(milliseconds: 500));

      final success = _appointmentService.confirmAppointment(appointmentId);

      if (success) {
        // تحديث قائمة المواعيد
        final updatedAppointments = state.appointments?.map((appointment) {
          if (appointment.id == appointmentId) {
            return appointment.copyWith(status: 'confirmed', updatedAt: DateTime.now());
          }
          return appointment;
        }).toList();

        emit(AppointmentCubitState(
          status: RequestStatus.loaded,
          message: 'تم تأكيد الموعد بنجاح',
          appointments: updatedAppointments,
          confirmedAppointmentId: appointmentId,
        ));
      } else {
        emit(const AppointmentCubitState(
          status: RequestStatus.error,
          message: 'فشل تأكيد الموعد',
        ));
      }
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء تأكيد الموعد: ${e.toString()}',
      ));
    }
  }

  // إلغاء موعد
  Future<void> cancelAppointment(String appointmentId) async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري إلغاء الموعد...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم إرسال البيانات إلى الخادم
      await Future.delayed(const Duration(milliseconds: 500));

      final success = _appointmentService.cancelAppointment(appointmentId);

      if (success) {
        // تحديث قائمة المواعيد
        final updatedAppointments = state.appointments?.map((appointment) {
          if (appointment.id == appointmentId) {
            return appointment.copyWith(status: 'cancelled', updatedAt: DateTime.now());
          }
          return appointment;
        }).toList();

        emit(AppointmentCubitState(
          status: RequestStatus.loaded,
          message: 'تم إلغاء الموعد بنجاح',
          appointments: updatedAppointments,
          cancelledAppointmentId: appointmentId,
        ));
      } else {
        emit(const AppointmentCubitState(
          status: RequestStatus.error,
          message: 'فشل إلغاء الموعد',
        ));
      }
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء إلغاء الموعد: ${e.toString()}',
      ));
    }
  }

  // الحصول على المواعيد المتاحة لطبيب معين في يوم معين
  Future<void> getAvailableTimeSlots(String doctorId, DateTime date) async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري التحقق من المواعيد المتاحة...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم جلب البيانات من الخادم
      await Future.delayed(const Duration(milliseconds: 500));

      final timeSlots = _appointmentService.getAvailableTimeSlots(doctorId, date);

      emit(AppointmentCubitState(
        status: RequestStatus.loaded,
        message: 'تم التحقق من المواعيد المتاحة',
        availableTimeSlots: timeSlots,
        selectedDate: date,
        selectedDoctorId: doctorId,
      ));
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء التحقق من المواعيد المتاحة: ${e.toString()}',
      ));
    }
  }

  // الحصول على جميع التخصصات الطبية
  Future<void> getSpecialties() async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري تحميل التخصصات...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم جلب البيانات من الخادم
      await Future.delayed(const Duration(milliseconds: 500));

      final specialties = _appointmentService.getSpecialties();

      emit(AppointmentCubitState(
        status: RequestStatus.loaded,
        message: 'تم تحميل التخصصات بنجاح',
        specialties: specialties,
      ));
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء تحميل التخصصات: ${e.toString()}',
      ));
    }
  }

  // الحصول على جميع الأطباء في تخصص معين
  Future<void> getDoctorsBySpecialty(String specialty) async {
    emit(const AppointmentCubitState(
      status: RequestStatus.loading,
      message: 'جاري تحميل الأطباء...',
    ));

    try {
      // في تطبيق حقيقي، قد يكون هناك تأخير بينما يتم جلب البيانات من الخادم
      await Future.delayed(const Duration(milliseconds: 500));

      final doctors = _appointmentService.getDoctorsBySpecialty(specialty);

      emit(AppointmentCubitState(
        status: RequestStatus.loaded,
        message: 'تم تحميل الأطباء بنجاح',
        doctors: doctors,
        selectedSpecialty: specialty,
      ));
    } catch (e) {
      emit(AppointmentCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء تحميل الأطباء: ${e.toString()}',
      ));
    }
  }
}
