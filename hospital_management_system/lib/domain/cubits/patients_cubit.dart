import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

part 'patients_cubit_state.dart';

class Patient {
  final String id;
  final String email;
  final String name;
  final String age;
  final String gender;
  final String diagnosis;
  final String admissionDate;

  Patient({
    required this.id,
    required this.email,
    required this.name,
    required this.age,
    required this.gender,
    required this.diagnosis,
    required this.admissionDate,
  });
}

class PatientsCubit extends Cubit<PatientsCubitState> {
  PatientsCubit() : super(const PatientsCubitInitial());

  // تحميل قائمة المرضى
  Future<void> loadPatients() async {
    emit(const PatientsCubitState(
      status: RequestStatus.loading,
      patients: [],
      message: 'جاري تحميل بيانات المرضى...',
    ));

    try {
      // محاكاة عملية تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final mockPatients = [
        Patient(
          id: '1',
          email: 'ahmed@gmail.com',
          name: 'أحمد محمد علي',
          age: '35',
          gender: 'ذكر',
          diagnosis: 'التهاب الزائدة الدودية',
          admissionDate: '2023-05-15',
        ),
        Patient(
          id: '2',
           email: 'ahmed2@gmail.com',
          name: 'فاطمة أحمد حسن',
          age: '28',
          gender: 'أنثى',
          diagnosis: 'التهاب الحلق',
          admissionDate: '2023-05-16',
        ),
        Patient(
          id: '3',
           email: 'ahmed3@gmail.com',
          name: 'محمد سعيد عبد الله',
          age: '42',
          gender: 'ذكر',
          diagnosis: 'ارتفاع ضغط الدم',
          admissionDate: '2023-05-17',
        ),
      ];

      emit(PatientsCubitState(
        status: RequestStatus.loaded,
        patients: mockPatients,
        message: 'تم تحميل بيانات المرضى بنجاح',
      ));
    } catch (e) {
      emit(PatientsCubitState(
        status: RequestStatus.error,
        patients: [],
        message: 'حدث خطأ أثناء تحميل بيانات المرضى: ${e.toString()}',
      ));
    }
  }

  // إضافة مريض جديد
  Future<void> addPatient(Patient patient) async {
    emit(const PatientsCubitState(
      status: RequestStatus.loading,
      patients: [],
      message: 'جاري إضافة مريض جديد...',
    ));

    try {
      // محاكاة عملية الإضافة
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final newPatient = Patient(
        id: '${state.patients.length + 1}',
        email: patient.email,
        name: patient.name,
        age: patient.age,
        gender: patient.gender,
        diagnosis: patient.diagnosis,
        admissionDate: DateTime.now().toIso8601String().split('T')[0],
      );

      emit(PatientsCubitState(
        status: RequestStatus.loaded,
        patients: [...state.patients, newPatient],
        message: 'تم إضافة المريض بنجاح',
      ));
    } catch (e) {
      emit(PatientsCubitState(
        status: RequestStatus.error,
        patients: state.patients,
        message: 'حدث خطأ أثناء إضافة المريض: ${e.toString()}',
      ));
    }
  }

  // تحديث بيانات مريض
  Future<void> updatePatient(String patientId, Patient updatedPatient) async {
    emit(const PatientsCubitState(
      status: RequestStatus.loading,
      patients: [],
      message: 'جاري تحديث بيانات المريض...',
    ));

    try {
      // محاكاة عملية التحديث
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedPatients = state.patients.map((patient) {
        return patient.id == patientId ? updatedPatient : patient;
      }).toList();

      emit(PatientsCubitState(
        status: RequestStatus.loaded,
        patients: updatedPatients,
        message: 'تم تحديث بيانات المريض بنجاح',
      ));
    } catch (e) {
      emit(PatientsCubitState(
        status: RequestStatus.error,
        patients: state.patients,
        message: 'حدث خطأ أثناء تحديث بيانات المريض: ${e.toString()}',
      ));
    }
  }

  // حذف مريض
  Future<void> deletePatient(String patientId) async {
    emit(const PatientsCubitState(
      status: RequestStatus.loading,
      patients: [],
      message: 'جاري حذف بيانات المريض...',
    ));

    try {
      // محاكاة عملية الحذف
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final filteredPatients = state.patients.where((patient) => patient.id != patientId).toList();

      emit(PatientsCubitState(
        status: RequestStatus.loaded,
        patients: filteredPatients,
        message: 'تم حذف بيانات المريض بنجاح',
      ));
    } catch (e) {
      emit(PatientsCubitState(
        status: RequestStatus.error,
        patients: state.patients,
        message: 'حدث خطأ أثناء حذف بيانات المريض: ${e.toString()}',
      ));
    }
  }
}
