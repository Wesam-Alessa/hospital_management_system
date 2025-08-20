part of 'doctors_cubit.dart';

class DoctorsCubitState extends Equatable {
  const DoctorsCubitState({
    this.status = RequestStatus.initial,
    this.doctors = const [],
    this.message = '',
  });

  final RequestStatus status;
  final List<Doctor> doctors;
  final String message;

  DoctorsCubitState copyWith({
    RequestStatus? status,
    List<Doctor>? doctors,
    String? message,
  }) {
    return DoctorsCubitState(
      status: status ?? this.status,
      doctors: doctors ?? this.doctors,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, doctors, message];
}

class DoctorsCubitInitial extends DoctorsCubitState {
  const DoctorsCubitInitial() : super();
}
