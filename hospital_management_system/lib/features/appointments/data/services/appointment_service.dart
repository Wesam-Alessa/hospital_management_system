import 'package:hospital_management_system/features/appointments/data/models/appointment_model.dart';

class AppointmentService {
  // قائمة المحاكاة لحجوزات المواعيد
  final List<AppointmentModel> _appointments = [
    // مواعيد محجوزة مسبقاً
    AppointmentModel(
      id: '1',
      patientId: '1',
      patientName: 'أحمد محمد',
      doctorId: '4',
      doctorName: 'د. سارة أحمد',
      specialty: 'طب عام',
      appointmentDate: DateTime.now().add(const Duration(days: 1)),
      appointmentTime: '10:00',
      status: 'confirmed',
      reason: 'فحص دوري',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    AppointmentModel(
      id: '2',
      patientId: '2',
      patientName: 'فاطة علي',
      doctorId: '5',
      doctorName: 'د. محمد علي',
      specialty: 'طب الأطفال',
      appointmentDate: DateTime.now().add(const Duration(days: 2)),
      appointmentTime: '14:30',
      status: 'confirmed',
      reason: 'تقييم نمو الطفل',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    AppointmentModel(
      id: '3',
      patientId: '3',
      patientName: 'محمد خالد',
      doctorId: '4',
      doctorName: 'د. سارة أحمد',
      specialty: 'طب عام',
      appointmentDate: DateTime.now().add(const Duration(days: 3)),
      appointmentTime: '09:15',
      status: 'pending',
      reason: 'شكوى من ألم في البطن',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  // الحصول على جميع مواعيد المريض
  List<AppointmentModel> getPatientAppointments(String patientId) {
    return _appointments.where((appointment) => appointment.patientId == patientId).toList();
  }

  // الحصول على جميع مواعيد الطبيب
  List<AppointmentModel> getDoctorAppointments(String doctorId) {
    return _appointments.where((appointment) => appointment.doctorId == doctorId).toList();
  }

  // حجز موعد جديد
  AppointmentModel bookAppointment({
    required String patientId,
    required String patientName,
    required String doctorId,
    required String doctorName,
    required String specialty,
    required DateTime appointmentDate,
    required String appointmentTime,
    required String reason,
  }) {
    // إنشاء موعد جديد
    final newAppointment = AppointmentModel(
      id: (_appointments.length + 1).toString(),
      patientId: patientId,
      patientName: patientName,
      doctorId: doctorId,
      doctorName: doctorName,
      specialty: specialty,
      appointmentDate: appointmentDate,
      appointmentTime: appointmentTime,
      status: 'pending',
      reason: reason,
      createdAt: DateTime.now(),
    );

    // إضافة الموعد للقائمة
    _appointments.add(newAppointment);
    return newAppointment;
  }

  // تأكيد موعد
  bool confirmAppointment(String appointmentId) {
    final appointmentIndex = _appointments.indexWhere((a) => a.id == appointmentId);
    if (appointmentIndex != -1) {
      _appointments[appointmentIndex] = _appointments[appointmentIndex].copyWith(
        status: 'confirmed',
        updatedAt: DateTime.now(),
      );
      return true;
    }
    return false;
  }

  // إلغاء موعد
  bool cancelAppointment(String appointmentId) {
    final appointmentIndex = _appointments.indexWhere((a) => a.id == appointmentId);
    if (appointmentIndex != -1) {
      _appointments[appointmentIndex] = _appointments[appointmentIndex].copyWith(
        status: 'cancelled',
        updatedAt: DateTime.now(),
      );
      return true;
    }
    return false;
  }

  // الحصول على المواعيد المتاحة لطبيب معين في يوم معين
  List<String> getAvailableTimeSlots(String doctorId, DateTime date) {
    // في تطبيق حقيقي، سيتم التحقق من جدول الطبيب في قاعدة البيانات
    // هنا نستخدم بيانات محاكاة

    // الحصول على جميع مواعيد الطبيب في اليوم المحدد
    final doctorAppointments = _appointments.where((appointment) {
      return appointment.doctorId == doctorId && 
             appointment.appointmentDate.year == date.year &&
             appointment.appointmentDate.month == date.month &&
             appointment.appointmentDate.day == date.day &&
             appointment.status != 'cancelled';
    }).toList();

    // الأوقات المحجوزة
    final bookedTimes = doctorAppointments.map((a) => a.appointmentTime).toSet();

    // جميع الأوقات المحتملة من 8 صباحاً إلى 4 مساءً (كل 30 دقيقة)
    const allTimeSlots = [
      '08:00', '08:30', '09:00', '09:30', '10:00', '10:30',
      '11:00', '11:30', '12:00', '12:30', '13:00', '13:30',
      '14:00', '14:30', '15:00', '15:30', '16:00'
    ];

    // إزالة الأوقات المحجوزة
    return allTimeSlots.where((time) => !bookedTimes.contains(time)).toList();
  }

  // الحصول على جميع التخصصات الطبية
  List<String> getSpecialties() {
    return [
      'طب عام',
      'طب الأطفال',
      'طب النساء والتوليد',
      'طب القلب',
      'الجراحة العامة',
      'العظام',
      'الجلدية',
      'طب الأسنان',
      'العيون',
      'الأشعة'
    ];
  }

  // الحصول على جميع الأطباء في تخصص معين
  List<Map<String, dynamic>> getDoctorsBySpecialty(String specialty) {
    // في تطبيق حقيقي، سيتم جلب هذه البيانات من قاعدة البيانات
    return [
      {
        'id': '4',
        'name': 'د. سارة أحمد',
        'specialty': 'طب عام',
        'rating': 4.8,
        'experience': '10 سنوات',
        'image': 'assets/images/doctor1.jpg'
      },
      {
        'id': '5',
        'name': 'د. محمد علي',
        'specialty': 'طب الأطفال',
        'rating': 4.6,
        'experience': '8 سنوات',
        'image': 'assets/images/doctor2.jpg'
      },
      {
        'id': '6',
        'name': 'د. فاطة عبد الله',
        'specialty': 'طب النساء والتوليد',
        'rating': 4.9,
        'experience': '12 سنوات',
        'image': 'assets/images/doctor3.jpg'
      },
      {
        'id': '7',
        'name': 'د. خالد سالم',
        'specialty': 'طب القلب',
        'rating': 4.7,
        'experience': '15 سنوات',
        'image': 'assets/images/doctor4.jpg'
      },
    ].where((doctor) => doctor['specialty'] == specialty).toList();
  }
}
