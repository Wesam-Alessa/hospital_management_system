part of 'appointment_cubit.dart';

class AppointmentCubitState extends Equatable {
  const AppointmentCubitState({
    this.status = RequestStatus.initial,
    this.message = '',
    this.appointments,
    this.bookedAppointment,
    this.confirmedAppointmentId,
    this.cancelledAppointmentId,
    this.availableTimeSlots,
    this.selectedDate,
    this.selectedDoctorId,
    this.specialties,
    this.doctors,
    this.selectedSpecialty,
  });

  final RequestStatus status;
  final String message;
  final List<AppointmentModel>? appointments;
  final AppointmentModel? bookedAppointment;
  final String? confirmedAppointmentId;
  final String? cancelledAppointmentId;
  final List<String>? availableTimeSlots;
  final DateTime? selectedDate;
  final String? selectedDoctorId;
  final List<String>? specialties;
  final List<Map<String, dynamic>>? doctors;
  final String? selectedSpecialty;

  AppointmentCubitState copyWith({
    RequestStatus? status,
    String? message,
    List<AppointmentModel>? appointments,
    AppointmentModel? bookedAppointment,
    String? confirmedAppointmentId,
    String? cancelledAppointmentId,
    List<String>? availableTimeSlots,
    DateTime? selectedDate,
    String? selectedDoctorId,
    List<String>? specialties,
    List<Map<String, dynamic>>? doctors,
    String? selectedSpecialty,
  }) {
    return AppointmentCubitState(
      status: status ?? this.status,
      message: message ?? this.message,
      appointments: appointments ?? this.appointments,
      bookedAppointment: bookedAppointment ?? this.bookedAppointment,
      confirmedAppointmentId: confirmedAppointmentId ?? this.confirmedAppointmentId,
      cancelledAppointmentId: cancelledAppointmentId ?? this.cancelledAppointmentId,
      availableTimeSlots: availableTimeSlots ?? this.availableTimeSlots,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedDoctorId: selectedDoctorId ?? this.selectedDoctorId,
      specialties: specialties ?? this.specialties,
      doctors: doctors ?? this.doctors,
      selectedSpecialty: selectedSpecialty ?? this.selectedSpecialty,
    );
  }

  @override
  List<Object?> get props => [
        status,
        message,
        appointments,
        bookedAppointment,
        confirmedAppointmentId,
        cancelledAppointmentId,
        availableTimeSlots,
        selectedDate,
        selectedDoctorId,
        specialties,
        doctors,
        selectedSpecialty,
      ];
}

class AppointmentCubitInitial extends AppointmentCubitState {
  const AppointmentCubitInitial() : super();
}
