import 'package:get_it/get_it.dart';
import 'package:hospital_management_system/domain/cubits/app_cubit.dart';
import 'package:hospital_management_system/domain/cubits/auth_cubit.dart';
import 'package:hospital_management_system/domain/cubits/navigation_cubit.dart';
import 'package:hospital_management_system/domain/cubits/patients_cubit.dart';
import 'package:hospital_management_system/domain/cubits/doctors_cubit.dart';
import 'package:hospital_management_system/domain/cubits/appointments_cubit.dart';
import 'package:hospital_management_system/domain/cubits/rooms_cubit.dart';
import 'package:hospital_management_system/domain/cubits/users_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupInjection() async {
  // تسجيل Cubits
  getIt.registerFactory<AppCubit>(() => AppCubit());
  getIt.registerFactory<AuthCubit>(() => AuthCubit());
  getIt.registerFactory<NavigationCubit>(() => NavigationCubit());
  getIt.registerFactory<PatientsCubit>(() => PatientsCubit());
  getIt.registerFactory<DoctorsCubit>(() => DoctorsCubit());
  getIt.registerFactory<AppointmentsCubit>(() => AppointmentsCubit());
  getIt.registerFactory<RoomsCubit>(() => RoomsCubit());
  getIt.registerFactory<UsersCubit>(() => UsersCubit());
}
