import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

part 'doctors_cubit_state.dart';

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String experience;
  final String contactNumber;
  final List<String> availableTimes;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.contactNumber,
    required this.availableTimes,
  });
}

class DoctorsCubit extends Cubit<DoctorsCubitState> {
  DoctorsCubit() : super(const DoctorsCubitInitial());

  // تحميل قائمة الأطباء
  Future<void> loadDoctors() async {
    emit(const DoctorsCubitState(
      status: RequestStatus.loading,
      doctors: [],
      message: 'جاري تحميل بيانات الأطباء...',
    ));

    try {
      // محاكاة عملية تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final mockDoctors = [
        Doctor(
          id: '1',
          name: 'د. أحمد محمد علي',
          specialty: 'طب عام',
          experience: '15 سنة',
          contactNumber: '0501234567',
          availableTimes: ['09:00 - 12:00', '16:00 - 18:00'],
        ),
        Doctor(
          id: '2',
          name: 'د. فاطمة أحمد حسن',
          specialty: 'أطفال',
          experience: '10 سنة',
          contactNumber: '0502345678',
          availableTimes: ['10:00 - 13:00', '17:00 - 19:00'],
        ),
        Doctor(
          id: '3',
          name: 'د. محمد سعيد عبد الله',
          specialty: 'جراحة عامة',
          experience: '20 سنة',
          contactNumber: '0503456789',
          availableTimes: ['08:00 - 11:00', '15:00 - 17:00'],
        ),
      ];

      emit(DoctorsCubitState(
        status: RequestStatus.loaded,
        doctors: mockDoctors,
        message: 'تم تحميل بيانات الأطباء بنجاح',
      ));
    } catch (e) {
      emit(DoctorsCubitState(
        status: RequestStatus.error,
        doctors: [],
        message: 'حدث خطأ أثناء تحميل بيانات الأطباء: ${e.toString()}',
      ));
    }
  }

  // إضافة طبيب جديد
  Future<void> addDoctor(Doctor doctor) async {
    emit(const DoctorsCubitState(
      status: RequestStatus.loading,
      doctors: [],
      message: 'جاري إضافة طبيب جديد...',
    ));

    try {
      // محاكاة عملية الإضافة
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final newDoctor = Doctor(
        id: '${state.doctors.length + 1}',
        name: doctor.name,
        specialty: doctor.specialty,
        experience: doctor.experience,
        contactNumber: doctor.contactNumber,
        availableTimes: doctor.availableTimes,
      );

      emit(DoctorsCubitState(
        status: RequestStatus.loaded,
        doctors: [...state.doctors, newDoctor],
        message: 'تم إضافة الطبيب بنجاح',
      ));
    } catch (e) {
      emit(DoctorsCubitState(
        status: RequestStatus.error,
        doctors: state.doctors,
        message: 'حدث خطأ أثناء إضافة الطبيب: ${e.toString()}',
      ));
    }
  }

  // تحديث بيانات طبيب
  Future<void> updateDoctor(String doctorId, Doctor updatedDoctor) async {
    emit(const DoctorsCubitState(
      status: RequestStatus.loading,
      doctors: [],
      message: 'جاري تحديث بيانات الطبيب...',
    ));

    try {
      // محاكاة عملية التحديث
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedDoctors = state.doctors.map((doctor) {
        return doctor.id == doctorId ? updatedDoctor : doctor;
      }).toList();

      emit(DoctorsCubitState(
        status: RequestStatus.loaded,
        doctors: updatedDoctors,
        message: 'تم تحديث بيانات الطبيب بنجاح',
      ));
    } catch (e) {
      emit(DoctorsCubitState(
        status: RequestStatus.error,
        doctors: state.doctors,
        message: 'حدث خطأ أثناء تحديث بيانات الطبيب: ${e.toString()}',
      ));
    }
  }

  // حذف طبيب
  Future<void> deleteDoctor(String doctorId) async {
    emit(const DoctorsCubitState(
      status: RequestStatus.loading,
      doctors: [],
      message: 'جاري حذف بيانات الطبيب...',
    ));

    try {
      // محاكاة عملية الحذف
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final filteredDoctors = state.doctors.where((doctor) => doctor.id != doctorId).toList();

      emit(DoctorsCubitState(
        status: RequestStatus.loaded,
        doctors: filteredDoctors,
        message: 'تم حذف بيانات الطبيب بنجاح',
      ));
    } catch (e) {
      emit(DoctorsCubitState(
        status: RequestStatus.error,
        doctors: state.doctors,
        message: 'حدث خطأ أثناء حذف بيانات الطبيب: ${e.toString()}',
      ));
    }
  }
}
