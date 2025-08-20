part of 'app_cubit.dart';

class AppCubitState extends Equatable {
  const AppCubitState({
    this.isDarkMode = false,
    this.locale,
    this.isConnected = true,
  });

  final bool isDarkMode;
  final Locale? locale;
  final bool isConnected;

  AppCubitState copyWith({
    bool? isDarkMode,
    Locale? locale,
    bool? isConnected,
  }) {
    return AppCubitState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      locale: locale ?? this.locale,
      isConnected: isConnected ?? this.isConnected,
    );
  }

  @override
  List<Object?> get props => [isDarkMode, locale, isConnected];
}

class AppCubitInitial extends AppCubitState {
  const AppCubitInitial()
      : super(
          isDarkMode: false,
          locale: const Locale('ar'),
          isConnected: true,
        );
}
