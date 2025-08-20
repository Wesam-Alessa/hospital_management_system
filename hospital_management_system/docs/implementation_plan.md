# خطة تنفيذ نظام إدارة المستشفى (HMS)

## الوحدة 0: الهيكل الأساسي (Base Project Setup) - قيد التنفيذ

### المكتمل:
- ✅ ملف الثوابت (app_constants.dart)
- ✅ ملف الأدوات المساعدة (app_utils.dart)
- ✅ ملف الأنماط (app_themes.dart)
- ✅ ملف التصميم المتجاوب (responsive_layout.dart)
- ✅ ملف AppBloc مع الأحداث والحالات
- ✅ ملف AuthBloc مع الأحداث والحالات
- ✅ ملف NavigationBloc مع الأحداث والحالات

### المتبقي:
- ❌ إنشاء ويدجات عامة مخصصة
- ❌ تهيئة نظام حقن التبعية (Dependency Injection)
- ❌ إعداد GoRouter للتنقل
- ❌ تعديل ملف main.dart لدعم الويب
- ❌ إنشاء ملفات البيانات الأساسية (models, repositories)

---

## الوحدة 1: وحدة المصادقة (Authentication Module) - التالية

### المطلوب:
1. نماذج البيانات:
   - UserModel (المستخدم)
   - LoginModel (بيانات تسجيل الدخول)
   - RegisterModel (بيانات التسجيل)

2. الـ BLoCs:
   - AuthenticationBloc (إدارة حالة تسجيل الدخول)
   - LoginBloc (إدارة عملية تسجيل الدخول)
   - RegisterBloc (إدارة عملية التسجيل)

3. الواجهات:
   - شاشة تسجيل الدخول (LoginView)
   - شاشة إنشاء حساب (RegisterView)
   - شاشة استعادة كلمة المرور (ForgotPasswordView)

4. الويدجات:
   - نموذج تسجيل الدخول (LoginForm)
   - نموذج التسجيل (RegisterForm)
   - مكون اختيار الدور (RoleSelector)

5. الخدمات:
   - AuthRepository (واجهة مصادقة المستخدمين)
   - AuthRepositoryImpl (تنفيذ مصادقة المستخدمين)
   - AuthRemoteDataSource (مصدر البيانات عن بعد)
   - AuthLocalDataSource (مصدر البيانات المحلي)

---

## الوحدة 2: وحدة المرضى (Patients Module)

### المطلوب:
1. نماذج البيانات:
   - PatientModel (بيانات المريض)
   - MedicalRecordModel (السجل الطبي)
   - PatientHistoryModel (تاريخ المريض)

2. الـ BLoCs:
   - PatientBloc (إدارة بيانات المرضى)
   - MedicalRecordBloc (إدارة السجلات الطبية)
   - PatientHistoryBloc (إدارة تاريخ المريض)

3. الواجهات:
   - قائمة المرضى (PatientsListView)
   - تفاصيل المريض (PatientDetailsView)
   - إضافة/تعديل مريض (PatientFormView)
   - السجلات الطبية (MedicalRecordsView)
   - تاريخ المريض (PatientHistoryView)

4. الويدجات:
   - نموذف بيانات المريض (PatientForm)
   - قائمة السجلات الطبية (MedicalRecordsList)
   - شريط تقدم المريض (PatientProgressIndicator)

5. الخدمات:
   - PatientRepository (واجهة إدارة المرضى)
   - PatientRepositoryImpl (تنفيذ إدارة المرضى)
   - MedicalRecordRepository (واجهة إدارة السجلات الطبية)
   - RemoteDataSource (مصدر البيانات عن بعد)
   - LocalDataSource (مصدر البيانات المحلي)

---

## الوحدة 3: وحدة الأطباء (Doctors Module)

### المطلوب:
1. نماذج البيانات:
   - DoctorModel (بيانات الطبيب)
   - SpecializationModel (التخصصات الطبية)
   - ScheduleModel (جداول الطبيب)

2. الـ BLoCs:
   - DoctorBloc (إدارة بيانات الأطباء)
   - SpecializationBloc (إدارة التخصصات الطبية)
   - ScheduleBloc (إدارة جداول الأطباء)

3. الواجهات:
   - قائمة الأطباء (DoctorsListView)
   - تفاصيل الطبيب (DoctorDetailsView)
   - إضافة/تعديل طبيب (DoctorFormView)
   - التخصصات الطبية (SpecializationsView)
   - جدول الطبيب (DoctorScheduleView)

4. الويدجات:
   - نموذف بيانات الطبيب (DoctorForm)
   - قائمة التخصصات (SpecializationsList)
   - مكون الجدول الزمني (ScheduleWidget)

5. الخدمات:
   - DoctorRepository (واجهة إدارة الأطباء)
   - DoctorRepositoryImpl (تنفيذ إدارة الأطباء)
   - SpecializationRepository (واجهة إدارة التخصصات)
   - RemoteDataSource (مصدر البيانات عن بعد)
   - LocalDataSource (مصدر البيانات المحلي)

---

## الوحدة 4: وحدة المواعيد (Appointments Module)

### المطلوب:
1. نماذج البيانات:
   - AppointmentModel (بيانات الموعد)
   - AppointmentStatusModel (حالة الموعد)
   - AppointmentHistoryModel (تاريخ المواعيد)

2. الـ BLoCs:
   - AppointmentBloc (إدارة المواعيد)
   - AppointmentHistoryBloc (إدارة تاريخ المواعيد)

3. الواجهات:
   - قائمة المواعيد (AppointmentsListView)
   - حجز موعد (AppointmentBookingView)
   - تفاصيل الموعد (AppointmentDetailsView)
   - تاريخ المواعيد (AppointmentHistoryView)

4. الويدجات:
   - نموذف حجز الموعد (AppointmentBookingForm)
   - مكون التقويم (CalendarWidget)
   - فلترة المواعيد (AppointmentFilter)

5. الخدمات:
   - AppointmentRepository (واجهة إدارة المواعيد)
   - AppointmentRepositoryImpl (تنفيذ إدارة المواعيد)
   - RemoteDataSource (مصدر البيانات عن بعد)
   - LocalDataSource (مصدر البيانات المحلي)

---

## الوحدة 5: وحدة الفواتير (Billing Module)

### المطلوب:
1. نماذج البيانات:
   - InvoiceModel (الفاتورة)
   - PaymentModel (المدفوعات)
   - InsuranceModel (التأمين الصحي)

2. الـ BLoCs:
   - InvoiceBloc (إدارة الفواتير)
   - PaymentBloc (إدارة المدفوعات)
   - InsuranceBloc (إدارة التأمين الصحي)

3. الواجهات:
   - قائمة الفواتير (InvoicesListView)
   - تفاصيل الفاتورة (InvoiceDetailsView)
   - إضافة فاتورة (InvoiceFormView)
   - المدفوعات (PaymentsView)
   - إدارة التأمين (InsuranceManagementView)

4. الويدجات:
   - نموذف الفاتورة (InvoiceForm)
   - قائمة المدفوعات (PaymentsList)
   - مكون بطاقة الدفع (PaymentCard)

5. الخدمات:
   - InvoiceRepository (واجهة إدارة الفواتير)
   - InvoiceRepositoryImpl (تنفيذ إدارة الفواتير)
   - PaymentRepository (واجهة إدارة المدفوعات)
   - RemoteDataSource (مصدر البيانات عن بعد)
   - LocalDataSource (مصدر البيانات المحلي)

---

## الوحدة 6: وحدة الإدارة (Admin Module)

### المطلوب:
1. نماذج البيانات:
   - RoomModel (الغرف)
   - ResourceModel (الموارد)
   - UserModel (المستخدمون)

2. الـ BLoCs:
   - RoomBloc (إدارة الغرف)
   - ResourceBloc (إدارة الموارد)
   - UserManagementBloc (إدارة المستخدمين)

3. الواجهات:
   - لوحة التحكم الإدارية (AdminDashboardView)
   - إدارة الغرف (RoomsManagementView)
   - إدارة الموارد (ResourcesManagementView)
   - إدارة المستخدمين (UsersManagementView)

4. الويدجات:
   - قائمة الغرف (RoomsList)
   - نموذف الغرفة (RoomForm)
   - قائمة الموارد (ResourcesList)
   - مكون لوحة التحكم (DashboardWidget)

5. الخدمات:
   - RoomRepository (واجهة إدارة الغرف)
   - RoomRepositoryImpl (تنفيذ إدارة الغرف)
   - ResourceRepository (واجهة إدارة الموارد)
   - RemoteDataSource (مصدر البيانات عن بعد)
   - LocalDataSource (مصدر البيانات المحلي)

---

## الوحدة 7: وحدة الإعدادات والتقارير (Settings & Reports Module)

### المطلوب:
1. نماذج البيانات:
   - SettingsModel (الإعدادات)
   - ReportModel (التقارير)
   - NotificationModel (الإشعارات)

2. الـ BLoCs:
   - SettingsBloc (إدارة الإعدادات)
   - ReportBloc (إدارة التقارير)
   - NotificationBloc (إدارة الإشعارات)

3. الواجهات:
   - الإعدادات (SettingsView)
   - التقارير (ReportsView)
   - الإشعارات (NotificationsView)

4. الويدجات:
   - إعدادات النظام (SystemSettings)
   - مكون التقرير (ReportWidget)
   - قائمة الإشعارات (NotificationsList)

5. الخدمات:
   - SettingsRepository (واجهة إدارة الإعدادات)
   - ReportRepository (واجهة إدارة التقارير)
   - NotificationRepository (واجهة إدارة الإشعارات)
   - RemoteDataSource (مصدر البيانات عن بعد)
   - LocalDataSource (مصدر البيانات المحلي)
