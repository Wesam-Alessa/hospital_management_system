import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'resources_cubit_state.dart';

class ResourcesCubit extends Cubit<ResourcesCubitState> {
  ResourcesCubit() : super( ResourcesCubitInitial());

  // تحميل الموارد
  void loadResources() {
    emit( ResourcesCubitLoading());

    // محاكاة استدعاء API للحصول على الموارد
    // في تطبيق حقيقي، سيتم هنا استدعاء API
    Future.delayed(const Duration(seconds: 1), () {
      emit(const ResourcesCubitLoaded());
    });
  }

  // إضافة مورد جديد
  void addResource(Map<String, dynamic> resourceData) {
    emit( ResourcesCubitLoading());

    // محاكاة استدعاء API لإضافة مورد
    // في تطبيق حقيقي، سيتم هنا استدعاء API
    Future.delayed(const Duration(seconds: 1), () {
      emit( ResourcesCubitOperationSuccess());
    });
  }

  // تحديث مورد
  void updateResource(String resourceId, Map<String, dynamic> resourceData) {
    emit( ResourcesCubitLoading());

    // محاكاة استدعاء API لتحديث مورد
    // في تطبيق حقيقي، سيتم هنا استدعاء API
    Future.delayed(const Duration(seconds: 1), () {
      emit( ResourcesCubitOperationSuccess());
    });
  }

  // حذف مورد
  void deleteResource(String resourceId) {
    emit( ResourcesCubitLoading());

    // محاكاة استدعاء API لحذف مورد
    // في تطبيق حقيقي، سيتم هنا استدعاء API
    Future.delayed(const Duration(seconds: 1), () {
      emit( ResourcesCubitOperationSuccess());
    });
  }
}
