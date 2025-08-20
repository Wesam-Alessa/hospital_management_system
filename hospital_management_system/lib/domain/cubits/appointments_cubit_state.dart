part of 'appointments_cubit.dart';

class AppointmentsCubitState extends Equatable {
  const AppointmentsCubitState({
    this.status = RequestStatus.initial,
    this.appointments = const [],
    this.message = '',
  });

  final RequestStatus status;
  final List<Appointment> appointments;
  final String message;

  AppointmentsCubitState copyWith({
    RequestStatus? status,
    List<Appointment>? appointments,
    String? message,
  }) {
    return AppointmentsCubitState(
      status: status ?? this.status,
      appointments: appointments ?? this.appointments,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, appointments, message];
}

class AppointmentsCubitInitial extends AppointmentsCubitState {
  const AppointmentsCubitInitial() : super();
}
