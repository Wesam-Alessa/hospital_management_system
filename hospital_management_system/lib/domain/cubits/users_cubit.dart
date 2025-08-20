import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

part 'users_cubit_state.dart';

class UsersCubit extends Cubit<UsersCubitState> {
  UsersCubit() : super(const UsersCubitInitial());

  // تحميل المستخدمين
  Future<void> loadUsers() async {
    emit(const UsersCubitState(
      status: RequestStatus.loading,
      users: [],
      message: 'جاري تحميل بيانات المستخدمين...',
    ));

    try {
      // محاكاة عملية تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final mockUsers = [
        User(
          id: '1',
          name: 'د. أحمد محمد علي',
          email: 'ahmed@hospital.com',
          role: 'طبيب',
          isActive: true,
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
        ),
        User(
          id: '2',
          name: 'ممرضة فاطمة أحمد',
          email: 'fatima@hospital.com',
          role: 'ممرضة',
          isActive: true,
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
        ),
        User(
          id: '3',
          name: 'محمد سعيد - استقبال',
          email: 'mohamed@hospital.com',
          role: 'موظف استقبال',
          isActive: false,
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
        ),
      ];

      emit(UsersCubitState(
        status: RequestStatus.loaded,
        users: mockUsers,
        message: 'تم تحميل بيانات المستخدمين بنجاح',
      ));
    } catch (e) {
      emit(UsersCubitState(
        status: RequestStatus.error,
        users: [],
        message: 'حدث خطأ أثناء تحميل بيانات المستخدمين: ${e.toString()}',
      ));
    }
  }

  // إضافة مستخدم جديد
  Future<void> addUser(User user) async {
    emit(UsersCubitState(
      status: RequestStatus.loading,
      users: state.users,
      message: 'جاري إضافة مستخدم جديد...',
    ));

    try {
      // محاكاة عملية الإضافة
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final newUser = User(
        id: '${state.users.length + 1}',
        name: user.name,
        email: user.email,
        role: user.role,
        isActive: user.isActive,
        createdAt: DateTime.now(),
      );

      emit(UsersCubitState(
        status: RequestStatus.loaded,
        users: [...state.users, newUser],
        message: 'تم إضافة المستخدم بنجاح',
      ));
    } catch (e) {
      emit(UsersCubitState(
        status: RequestStatus.error,
        users: state.users,
        message: 'حدث خطأ أثناء إضافة المستخدم: ${e.toString()}',
      ));
    }
  }

  // تحديث مستخدم
  Future<void> updateUser(String userId, User updatedUser) async {
    emit(UsersCubitState(
      status: RequestStatus.loading,
      users: state.users,
      message: 'جاري تحديث بيانات المستخدم...',
    ));

    try {
      // محاكاة عملية التحديث
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedUsers = state.users.map((user) {
        return user.id == userId ? updatedUser.copyWith(id: userId) : user;
      }).toList();

      emit(UsersCubitState(
        status: RequestStatus.loaded,
        users: updatedUsers,
        message: 'تم تحديث بيانات المستخدم بنجاح',
      ));
    } catch (e) {
      emit(UsersCubitState(
        status: RequestStatus.error,
        users: state.users,
        message: 'حدث خطأ أثناء تحديث بيانات المستخدم: ${e.toString()}',
      ));
    }
  }

  // حذف مستخدم
  Future<void> deleteUser(String userId) async {
    emit(UsersCubitState(
      status: RequestStatus.loading,
      users: state.users,
      message: 'جاري حذف المستخدم...',
    ));

    try {
      // محاكاة عملية الحذف
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final filteredUsers = state.users.where((user) => user.id != userId).toList();

      emit(UsersCubitState(
        status: RequestStatus.loaded,
        users: filteredUsers,
        message: 'تم حذف المستخدم بنجاح',
      ));
    } catch (e) {
      emit(UsersCubitState(
        status: RequestStatus.error,
        users: state.users,
        message: 'حدث خطأ أثناء حذف المستخدم: ${e.toString()}',
      ));
    }
  }

  // تغيير دور المستخدم
  Future<void> changeUserRole(String userId, String newRole) async {
    emit(UsersCubitState(
      status: RequestStatus.loading,
      users: state.users,
      message: 'جاري تغيير دور المستخدم...',
    ));

    try {
      // محاكاة عملية التغيير
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedUsers = state.users.map((user) {
        return user.id == userId ? user.copyWith(role: newRole) : user;
      }).toList();

      emit(UsersCubitState(
        status: RequestStatus.loaded,
        users: updatedUsers,
        message: 'تم تغيير دور المستخدم بنجاح',
      ));
    } catch (e) {
      emit(UsersCubitState(
        status: RequestStatus.error,
        users: state.users,
        message: 'حدث خطأ أثناء تغيير دور المستخدم: ${e.toString()}',
      ));
    }
  }

  // تعطيل/تفعيل حساب المستخدم
  Future<void> toggleUserAccountStatus(String userId, bool isActive) async {
    emit(UsersCubitState(
      status: RequestStatus.loading,
      users: state.users,
      message: 'جاري تغيير حالة حساب المستخدم...',
    ));

    try {
      // محاكاة عملية التغيير
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedUsers = state.users.map((user) {
        return user.id == userId ? user.copyWith(isActive: isActive) : user;
      }).toList();

      emit(UsersCubitState(
        status: RequestStatus.loaded,
        users: updatedUsers,
        message: 'تم تغيير حالة حساب المستخدم بنجاح',
      ));
    } catch (e) {
      emit(UsersCubitState(
        status: RequestStatus.error,
        users: state.users,
        message: 'حدث خطأ أثناء تغيير حالة حساب المستخدم: ${e.toString()}',
      ));
    }
  }
}
