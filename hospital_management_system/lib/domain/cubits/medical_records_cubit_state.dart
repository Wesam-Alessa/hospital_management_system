part of 'medical_records_cubit.dart';

class MedicalRecordsCubitState extends Equatable {
  const MedicalRecordsCubitState({
    this.status = RequestStatus.initial,
    this.records = const [],
    this.message = '',
  });

  final RequestStatus status;
  final List<Map<String, dynamic>> records;
  final String message;

  MedicalRecordsCubitState copyWith({
    RequestStatus? status,
    List<Map<String, dynamic>>? records,
    String? message,
  }) {
    return MedicalRecordsCubitState(
      status: status ?? this.status,
      records: records ?? this.records,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, records, message];
}

class MedicalRecordsCubitInitial extends MedicalRecordsCubitState {
  const MedicalRecordsCubitInitial() : super();
}