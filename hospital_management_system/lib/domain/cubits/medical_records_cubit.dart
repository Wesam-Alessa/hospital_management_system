import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

part 'medical_records_cubit_state.dart';

class MedicalRecordsCubit extends Cubit<MedicalRecordsCubitState> {
  MedicalRecordsCubit() : super(const MedicalRecordsCubitInitial());

  // تحميل السجلات الطبية
  Future<void> loadMedicalRecords() async {
    emit(const MedicalRecordsCubitState(
      status: RequestStatus.loading,
      message: 'جاري تحميل السجلات الطبية...',
    ));

    try {
      // محاكاة عملية تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final records = [
        {
          'id': '1',
          'patientName': 'أحمد محمد',
          'diagnosis': 'التهاب في المعدة',
          'date': '2024-01-15',
          'doctor': 'د. محمد علي',
          'treatment': 'مضادات حيوية وراحة',
        },
        {
          'id': '2',
          'patientName': 'فاطمة أحمد',
          'diagnosis': 'ارتفاع ضغط الدم',
          'date': '2024-01-14',
          'doctor': 'د. سارة حسن',
          'treatment': 'أدوية ضغط الدم ونظام غذائي',
        },
        {
          'id': '3',
          'patientName': 'محمد عبدالله',
          'diagnosis': 'كسر في اليد اليمنى',
          'date': '2024-01-13',
          'doctor': 'د. عمر خالد',
          'treatment': 'جبيرة وراحة لمدة 6 أسابيع',
        },
      ];

      emit(MedicalRecordsCubitState(
        status: RequestStatus.loaded,
        records: records,
        message: 'تم تحميل السجلات الطبية بنجاح',
      ));
    } catch (e) {
      emit(MedicalRecordsCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء تحميل السجلات الطبية: \${e.toString()}',
      ));
    }
  }

  // إضافة سجل طبي جديد
  Future<void> addMedicalRecord({
    required String patientName,
    required String diagnosis,
    required String doctor,
    required String treatment,
  }) async {
    emit(const MedicalRecordsCubitState(
      status: RequestStatus.loading,
      message: 'جاري إضافة السجل الطبي...',
    ));

    try {
      // محاكاة عملية إضافة السجل
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      emit(const MedicalRecordsCubitState(
        status: RequestStatus.loaded,
        message: 'تم إضافة السجل الطبي بنجاح',
      ));

      // إعادة تحميل السجلات
      loadMedicalRecords();
    } catch (e) {
      emit(MedicalRecordsCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء إضافة السجل الطبي: \${e.toString()}',
      ));
    }
  }

  // تحديث سجل طبي
  Future<void> updateMedicalRecord({
    required String id,
    required String patientName,
    required String diagnosis,
    required String doctor,
    required String treatment,
  }) async {
    emit(const MedicalRecordsCubitState(
      status: RequestStatus.loading,
      message: 'جاري تحديث السجل الطبي...',
    ));

    try {
      // محاكاة عملية تحديث السجل
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      emit(const MedicalRecordsCubitState(
        status: RequestStatus.loaded,
        message: 'تم تحديث السجل الطبي بنجاح',
      ));

      // إعادة تحميل السجلات
      loadMedicalRecords();
    } catch (e) {
      emit(MedicalRecordsCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء تحديث السجل الطبي: \${e.toString()}',
      ));
    }
  }

  // حذف سجل طبي
  Future<void> deleteMedicalRecord(String id) async {
    emit(const MedicalRecordsCubitState(
      status: RequestStatus.loading,
      message: 'جاري حذف السجل الطبي...',
    ));

    try {
      // محاكاة عملية حذف السجل
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      emit(const MedicalRecordsCubitState(
        status: RequestStatus.loaded,
        message: 'تم حذف السجل الطبي بنجاح',
      ));

      // إعادة تحميل السجلات
      loadMedicalRecords();
    } catch (e) {
      emit(MedicalRecordsCubitState(
        status: RequestStatus.error,
        message: 'حدث خطأ أثناء حذف السجل الطبي: \${e.toString()}',
      ));
    }
  }
}