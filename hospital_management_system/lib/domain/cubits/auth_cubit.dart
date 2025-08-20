import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

part 'auth_cubit_state.dart';

// نموذج بيانات المستخدم
class UserModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? phone;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'phone': phone,
    };
  }
}

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit() : super(const AuthCubitInitial());

  // قائمة المستخدمين المحاكاة
  final List<UserModel> _users = [
    // حسابات المرضى
    UserModel(
      id: '1',
      name: 'أحمد محمد',
      email: 'patient1@example.com',
      role: 'patient',
      phone: '0591234567',
    ),
    UserModel(
      id: '2',
      name: 'فاطة علي',
      email: 'patient2@example.com',
      role: 'patient',
      phone: '0592345678',
    ),
    UserModel(
      id: '3',
      name: 'محمد خالد',
      email: 'patient3@example.com',
      role: 'patient',
      phone: '0593456789',
    ),
    // حسابات الأطباء
    UserModel(
      id: '4',
      name: 'د. سارة أحمد',
      email: 'doctor1@example.com',
      role: 'doctor',
      phone: '0594567890',
    ),
    UserModel(
      id: '5',
      name: 'د. محمد علي',
      email: 'doctor2@example.com',
      role: 'doctor',
      phone: '0595678901',
    ),
    // حساب المسؤول
    UserModel(
      id: '6',
      name: 'المسؤول',
      email: 'admin@example.com',
      role: 'admin',
      phone: '0596789012',
    ),
  ];

  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;

  // تسجيل الدخول
  Future<void> login(String email, String password) async {
    emit(const AuthCubitState(
      status: RequestStatus.loading,
      message: 'جاري تسجيل الدخول...',
    ));

    try {
      // محاكاة عملية تسجيل الدخول
      await Future.delayed(const Duration(seconds: 2));

      // البحث عن المستخدم بالبريد الإلكتروني
      final user = _users.firstWhere(
        (u) => u.email == email,
        orElse: () => UserModel(
          id: '',
          name: '',
          email: '',
          role: '',
        ),
      );

      if (user.id.isNotEmpty) {
        // التحقق من كلمة المرور (في تطبيق حقيقي سيتم التحقق من الخادم)
        // هنا نستخدم كلمات مرور بسيطة للمحاكاة
        bool isPasswordValid = false;

        if (email == 'admin@example.com') {
          isPasswordValid = password == 'admin123';
        } else if (email.startsWith('patient')) {
          isPasswordValid = password == 'patient123';
        } else if (email.startsWith('doctor')) {
          isPasswordValid = password == 'doctor123';
        }

        if (isPasswordValid) {
          _currentUser = user;
          emit(AuthCubitState(
            status: RequestStatus.loaded,
            isAuthenticated: true,
            message: 'تم تسجيل الدخول بنجاح',
            user: user,
          ));
        } else {
          emit(const AuthCubitState(
            status: RequestStatus.error,
            isAuthenticated: false,
            message: 'كلمة المرور غير صحيحة',
          ));
        }
      } else {
        emit(const AuthCubitState(
          status: RequestStatus.error,
          isAuthenticated: false,
          message: 'البريد الإلكتروني غير مسجل',
        ));
      }
    } catch (e) {
      emit(AuthCubitState(
        status: RequestStatus.error,
        isAuthenticated: false,
        message: 'حدث خطأ أثناء تسجيل الدخول: ${e.toString()}',
      ));
    }
  }

  // تسجيل الحساب الجديد
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    String? phone,
    String role = 'patient', // الافتراضي هو مريض
  }) async {
    emit(const AuthCubitState(
      status: RequestStatus.loading,
      message: 'جاري إنشاء حساب جديد...',
    ));

    try {
      // التحقق من تطابق كلمة المرور
      if (password != confirmPassword) {
        emit(const AuthCubitState(
          status: RequestStatus.error,
          isAuthenticated: false,
          message: 'كلمة المرور وتأكيد كلمة المرور غير متطابقين',
        ));
        return;
      }

      // محاكاة عملية التسجيل
      await Future.delayed(const Duration(seconds: 2));

      // التحقق إذا كان البريد الإلكتروني مسجل مسبقاً
      if (_users.any((u) => u.email == email)) {
        emit(const AuthCubitState(
          status: RequestStatus.error,
          isAuthenticated: false,
          message: 'البريد الإلكتروني مسجل بالفعل',
        ));
        return;
      }

      // إنشاء مستخدم جديد
      final newUser = UserModel(
        id: (_users.length + 1).toString(), // في تطبيق حقيقي سيتم توليد ID فريد
        name: name,
        email: email,
        role: role,
        phone: phone,
      );

      // إضافة المستخدم للقائمة (في تطبيق حقيقي سيتم حفظه في قاعدة البيانات)
      _users.add(newUser);

      // تسجيل دخول المستخدم تلقائياً بعد التسجيل
      _currentUser = newUser;
      emit(AuthCubitState(
        status: RequestStatus.loaded,
        isAuthenticated: true,
        message: 'تم إنشاء الحساب بنجاح',
        user: newUser,
      ));
    } catch (e) {
      emit(AuthCubitState(
        status: RequestStatus.error,
        isAuthenticated: false,
        message: 'حدث خطأ أثناء إنشاء الحساب: ${e.toString()}',
      ));
    }
  }

  // تسجيل الخروج
  void logout() {
    _currentUser = null;
    emit(const AuthCubitState(
      status: RequestStatus.loaded,
      isAuthenticated: false,
      message: 'تم تسجيل الخروج بنجاح',
    ));
  }

  // التحقق من حالة المصادقة
  void checkAuthStatus() {
    // في تطبيق حقيقي، سيتم التحقق من حالة المصادقة من التخزين المحلي
    emit(const AuthCubitState(
      status: RequestStatus.loaded,
      isAuthenticated: false,
      message: '',
    ));
  }

  // الحصول على بيانات المستخدم الحالي
  UserModel? getCurrentUser() {
    return _currentUser;
  }

  // التحقق من صلاحيات المستخدم
  bool hasPermission(String requiredRole) {
    return _currentUser?.role == requiredRole;
  }


}
