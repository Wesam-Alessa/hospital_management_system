import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'navigation_cubit_state.dart';

class NavigationCubit extends Cubit<NavigationCubitState> {
  NavigationCubit() : super(const NavigationCubitInitial());

  // الانتقال إلى شاشة معينة
  void navigateTo(String routeName) {
    emit(NavigationCubitState(currentRoute: routeName));
  }

  // العودة إلى الشاشة السابقة
  void goBack() {
    // في تطبيق حقيقي، سيتم هنا استخدام Navigator.pop()
    // هنا نقوم فقط بتحديث الحالة
    final currentRoute = state.currentRoute;
    if (currentRoute != "/") {
      emit( NavigationCubitState(currentRoute: "/"));
    }
  }

  // الانتقال إلى شاشة الدخول
  void goToLogin() {
    emit( NavigationCubitState(currentRoute: "/login"));
  }

  // الانتقال إلى شاشة التسجيل
  void goToRegister() {
    emit( NavigationCubitState(currentRoute: "/register"));
  }

  // الانتقال إلى الشاشة الرئيسية
  void goToHome() {
    emit(NavigationCubitState(currentRoute: "/"));
  }

  // الانتقال إلى شاشة الإعدادات
  void goToSettings() {
    emit( NavigationCubitState(currentRoute: "/settings"));
  }
}
