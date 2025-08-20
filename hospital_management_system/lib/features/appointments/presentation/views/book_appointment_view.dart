// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/features/appointments/data/services/appointment_service.dart';
import 'package:intl/intl.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/widgets/custom_elevated_button.dart';
import 'package:hospital_management_system/core/widgets/custom_text_field.dart';
import 'package:hospital_management_system/features/appointments/domain/cubits/appointment_cubit.dart';

class BookAppointmentView extends StatefulWidget {
  const BookAppointmentView({super.key});

  @override
  State<BookAppointmentView> createState() => _BookAppointmentViewState();
}

class _BookAppointmentViewState extends State<BookAppointmentView> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  String? _selectedSpecialty;
  String? _selectedDoctorId;
  String? _selectedDoctorName;
  DateTime? _selectedDate;
  String? _selectedTime;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  // دالة للحصول على أول يوم متاح بعد اليوم الحالي مع تجنب أيام الجمعة والسبت
  DateTime _getNextAvailableDate() {
    DateTime date = DateTime.now().add(const Duration(days: 1));
    // تخطي أيام الجمعة (5) والسبت (6)
    while (date.weekday == 5 || date.weekday == 6) {
      date = date.add(const Duration(days: 1));
    }
    return date;
  }

  // دالة لعرض رسالة عند عدم وجود أطباء للتخصص المختار
  Widget _buildNoDoctorsSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'لا يوجد أطباء متاحون لهذا التخصص',
              style: TextStyle(
                fontSize: 16,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // إعادة تعيين جميع القيم المختارة
                setState(() {
                  _selectedSpecialty = null;
                  _selectedDoctorId = null;
                  _selectedDoctorName = null;
                  _selectedDate = null;
                  _selectedTime = null;
                });

                // عمل رفرش للصفحة عن طريق إعادة جلب التخصصات
                final cubit = context.read<AppointmentCubit>();
                cubit.getSpecialties();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 40),
              ),
              child: const Text('اختر تخصص آخر'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppointmentCubit(AppointmentService())..getSpecialties(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('حجز موعد جديد'),
              centerTitle: true,
            ),
            body: BlocBuilder<AppointmentCubit, AppointmentCubitState>(
              builder: (context, state) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // اختيار التخصص
                        _buildSpecialtySection(context, state),

                        // إظهار قسم اختيار الطبيب فقط إذا كان هناك تخصص مختار وهناك أطباء لهذا التخصص
                        if (_selectedSpecialty != null && 
                            state.doctors != null && 
                            state.doctors!.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          // اختيار الطبيب
                          _buildDoctorSection(context, state),
                        ],

                        // إظهار رسالة عند عدم وجود أطباء للتخصص المختار
                        if (_selectedSpecialty != null && 
                            state.doctors != null && 
                            state.doctors!.isEmpty) ...[
                          const SizedBox(height: 24),
                          // رسالة عدم وجود أطباء
                          _buildNoDoctorsSection(context),
                        ],

                        if (_selectedDoctorId != null) ...[
                          const SizedBox(height: 24),
                          // اختيار التاريخ
                          _buildDateSection(context),

                          if (_selectedDate != null) ...[
                            const SizedBox(height: 24),
                            // اختيار الوقت
                            _buildTimeSection(context, state),
                          ],
                        ],

                        if (_selectedTime != null) ...[
                          const SizedBox(height: 24),
                          // سبب الزيارة
                          _buildReasonSection(),
                        ],

                        if (_selectedTime != null) ...[
                          const SizedBox(height: 32),
                          // زر الحجز
                          _buildBookButton(context, state),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildSpecialtySection(BuildContext context, AppointmentCubitState state) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'اختر التخصص الطبي',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (state.status == RequestStatus.loading && state.specialties == null)
              const Center(child: CircularProgressIndicator())
            else
              DropdownButtonFormField<String>(
                value: _selectedSpecialty,
                hint: const Text('اختر التخصص'),
                items: (state.specialties ?? []).map((specialty) {
                  return DropdownMenuItem<String>(
                    value: specialty,
                    child: Text(specialty),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedSpecialty = value;
                    _selectedDoctorId = null;
                    _selectedDoctorName = null;
                  });

                  if (value != null) {
                    context.read<AppointmentCubit>().getDoctorsBySpecialty(value);
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء اختيار التخصص';
                  }
                  return null;
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorSection(BuildContext context, AppointmentCubitState state) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'اختر الطبيب',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (state.status == RequestStatus.loading && state.doctors == null)
              const Center(child: CircularProgressIndicator())
            else if (state.doctors != null && state.doctors!.isEmpty)
              Column(
                children: [
                  const Text(
                    'لا يوجد أطباء متاحون لهذا التخصص',
                    style: TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedSpecialty = null;
                        _selectedDoctorId = null;
                        _selectedDoctorName = null;
                      });
                    },
                    child: const Text('اختر تخصص آخر'),
                  ),
                ],
              )
            else
              DropdownButtonFormField<String>(
                value: _selectedDoctorId,
                hint: const Text('اختر الطبيب'),
                items: (state.doctors ?? []).map((doctor) {
                  return DropdownMenuItem<String>(
                    value: doctor['id'],
                    child: Text(doctor['name']),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedDoctorId = value;
                    final selectedDoctor = (state.doctors ?? [])
                        .firstWhere((d) => d['id'] == value);
                    _selectedDoctorName = selectedDoctor['name'];
                    _selectedDate = null;
                    _selectedTime = null;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء اختيار الطبيب';
                  }
                  return null;
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'اختر التاريخ',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: () async {
                final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: _getNextAvailableDate(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                  selectableDayPredicate: (DateTime day) {
                    // إلغاء جميع أيام الجمعة (5) والسبت (6) على مدار السنة
                    // DateTime.weekday: 1=الإثنين, 2=الثلاثاء, 3=الأربعاء, 4=الخميس, 5=الجمعة, 6=السبت, 7=الأحد
                    if (day.weekday == DateTime.friday || day.weekday == DateTime.saturday) {
                      return false; // تعطيل أيام الجمعة والسبت
                    }
                    return true; // السماح ببقية الأيام
                  },
                );

                if (pickedDate != null) {
                  setState(() {
                    _selectedDate = pickedDate;
                    _selectedTime = null;
                  });

                  // جلب أوقات المتاحة بعد اختيار التاريخ
                  final cubit = context.read<AppointmentCubit>();
                  cubit.getAvailableTimeSlots(
                    _selectedDoctorId!,
                    pickedDate,
                  );
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedDate != null
                          ? DateFormat('yyyy-MM-dd').format(_selectedDate!)
                          : 'اختر التاريخ',
                      style: TextStyle(
                        color: _selectedDate != null ? Colors.black : Colors.grey,
                      ),
                    ),
                    const Icon(Icons.calendar_today),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSection(BuildContext context, AppointmentCubitState state) {
    return BlocBuilder<AppointmentCubit, AppointmentCubitState>(
      builder: (context, state) {
        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'اختر الوقت',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                if (state.status == RequestStatus.loading && state.selectedDate == _selectedDate)
                  const Center(child: CircularProgressIndicator())
                else
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: (state.availableTimeSlots ?? []).map((time) {
                      final isSelected = _selectedTime == time;
                      return ChoiceChip(
                        label: Text(time),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedTime = selected ? time : null;
                          });
                        },
                        backgroundColor: AppThemes.lightGreyColor,
                        selectedColor: AppThemes.primaryColor,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      );
                    }).toList(),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReasonSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'سبب الزيارة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              labelText: 'أدخل سبب الزيارة',
              hintText: 'مثال: فحص دوري، شكوى من ألم في الرأس...',
              controller: _reasonController,
              maxLines: 3,
              textAlign: TextAlign.right,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال سبب الزيارة';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookButton(BuildContext context, AppointmentCubitState state) {
    return BlocConsumer<AppointmentCubit, AppointmentCubitState>(
      listener: (context, state) {
        if (state.status == RequestStatus.loaded && state.bookedAppointment != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('تم حجز الموعد بنجاح!'),
              backgroundColor: AppThemes.successColor,
            ),
          );

          // تحديث قائمة المواعيد قبل العودة
          // نمرر معلومات المريض لتحديث قائمة المواعيد
          final patientId = '1'; // سيتم استبدال هذا بمعرف المريض الحقيقي
          final cubit = context.read<AppointmentCubit>();
          cubit.getPatientAppointments(patientId);

          // الانتظار قليلاً لتحديث البيانات قبل العودة
          // ثم العودة مع تحديث الصفحة السابقة
          Future.delayed(const Duration(milliseconds: 500), () {
            Navigator.pop(context, true); // تمرير true للإشارة إلى وجود تحديث
          });
        } else if (state.status == RequestStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppThemes.errorColor,
            ),
          );
        }
      },
      builder: (context, state) {
        return CustomElevatedButton(
          text: state.status == RequestStatus.loading
              ? 'جاري الحجز...'
              : 'حجز الموعد',
          onPressed: state.status == RequestStatus.loading
              ? null
              : () {
                  if (_formKey.currentState!.validate()) {
                    final cubit = context.read<AppointmentCubit>();
                    cubit.bookAppointment(
                      patientId: '1', // سيتم جلب هذا من بيانات المستخدم الحالي
                      patientName: 'أحمد محمد', // سيتم جلب هذا من بيانات المستخدم الحالي
                      doctorId: _selectedDoctorId!,
                      doctorName: _selectedDoctorName!,
                      specialty: _selectedSpecialty!,
                      appointmentDate: _selectedDate!,
                      appointmentTime: _selectedTime!,
                      reason: _reasonController.text,
                    );
                  }
                },
          isLoading: state.status == RequestStatus.loading,
        );
      },
    );
  }
}
