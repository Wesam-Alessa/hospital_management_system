import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/router/app_router.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/constants/app_utils.dart';
import 'package:hospital_management_system/core/di/injection.dart';
import 'package:hospital_management_system/domain/cubits/app_cubit.dart';
import 'package:hospital_management_system/domain/cubits/auth_cubit.dart';
import 'package:hospital_management_system/domain/cubits/navigation_cubit.dart';
import 'package:hospital_management_system/domain/cubits/patients_cubit.dart';
import 'package:hospital_management_system/domain/cubits/doctors_cubit.dart';
import 'package:hospital_management_system/domain/cubits/appointments_cubit.dart';
import 'package:hospital_management_system/domain/cubits/rooms_cubit.dart';
import 'package:hospital_management_system/domain/cubits/users_cubit.dart';

class HospitalManagementApp extends StatelessWidget {
  const HospitalManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppCubit>(
          create: (context) => getIt<AppCubit>(),
        ),
        BlocProvider<AuthCubit>(
          create: (context) => getIt<AuthCubit>(),
        ),
        BlocProvider<NavigationCubit>(
          create: (context) => getIt<NavigationCubit>(),
        ),
        BlocProvider<PatientsCubit>(
          create: (context) => getIt<PatientsCubit>(),
        ),
        BlocProvider<DoctorsCubit>(
          create: (context) => getIt<DoctorsCubit>(),
        ),
        BlocProvider<AppointmentsCubit>(
          create: (context) => getIt<AppointmentsCubit>(),
        ),
        BlocProvider<RoomsCubit>(
          create: (context) => getIt<RoomsCubit>(),
        ),
        BlocProvider<UsersCubit>(
          create: (context) => getIt<UsersCubit>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'نظام إدارة المستشفيات',
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        locale: const Locale('ar', 'SA'),
        localizationsDelegates: AppUtils.allLocalizationsDelegates,
        supportedLocales: AppUtils.supportedLocales,
      ),
    );
  }
}
