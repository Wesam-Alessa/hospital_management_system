part of 'patients_cubit.dart';

class PatientsCubitState extends Equatable {
  const PatientsCubitState({
    this.status = RequestStatus.initial,
    this.patients = const [],
    this.message = '',
  });

  final RequestStatus status;
  final List<Patient> patients;
  final String message;

  PatientsCubitState copyWith({
    RequestStatus? status,
    List<Patient>? patients,
    String? message,
  }) {
    return PatientsCubitState(
      status: status ?? this.status,
      patients: patients ?? this.patients,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, patients, message];
}

class PatientsCubitInitial extends PatientsCubitState {
  const PatientsCubitInitial() : super();
}
