import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'app_cubit_state.dart';

class AppCubit extends Cubit<AppCubitState> {
  AppCubit() : super( AppCubitInitial());

  // تغيير وضع المظهر (الداكن/الفاتح)
  void toggleTheme() {
    final currentState = state;
    emit(currentState.copyWith(isDarkMode: !currentState.isDarkMode));
  }

  // تغيير اللغة
  void changeLanguage(String languageCode) {
    final currentState = state;
    emit(currentState.copyWith(locale: Locale(languageCode)));
  }

  // تغيير حالة الاتصال
  void toggleConnection() {
    final currentState = state;
    emit(currentState.copyWith(isConnected: !currentState.isConnected));
  }
}
