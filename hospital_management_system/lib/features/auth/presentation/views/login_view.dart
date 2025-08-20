import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/core/widgets/custom_elevated_button.dart';
import 'package:hospital_management_system/core/widgets/custom_text_field.dart';
import 'package:hospital_management_system/domain/cubits/auth_cubit.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول'),
        centerTitle: true,
      ),
      body: BlocListener<AuthCubit, AuthCubitState>(
        listener: (context, state) {
          if (state.status == RequestStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppThemes.errorColor,
              ),
            );
          } else if (state.status == RequestStatus.loaded && state.isAuthenticated) {
            // تم تسجيل الدخول بنجاح، التوجيه حسب دور المستخدم
            final user = state.user;
            if (user != null) {
              if (user.role == 'admin') {
                context.go('/dashboard');
              } else if (user.role == 'patient') {
                context.go('/patient-dashboard');
              } else if (user.role == 'doctor') {
                context.go('/doctor-dashboard');
              }
            }
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BlocBuilder<AuthCubit, AuthCubitState>(
                    builder: (context, state) {
                      return Text(
                        state.user?.role == 'patient' 
                            ? 'بوابة المريض'
                            : 'نظام إدارة المستشفيات',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: state.user?.role == 'patient' 
                              ? AppThemes.primaryColor 
                              : Colors.black,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),
                  BlocBuilder<AuthCubit, AuthCubitState>(
                    builder: (context, state) {
                      return CustomTextField(
                        labelText: 'البريد الإلكتروني',
                        hintText: state.user?.role == 'patient' 
                            ? 'patient1@example.com' 
                            : 'admin@example.com',
                        controller: _emailController,
                        prefixIcon: Icons.email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'الرجاء إدخال البريد الإلكتروني';
                          }
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                            return 'البريد الإلكتروني غير صحيح';
                          }
                          return null;
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<AuthCubit, AuthCubitState>(
                    builder: (context, state) {
                      return CustomTextField(
                        labelText: 'كلمة المرور',
                        hintText: '••••••••',
                        controller: _passwordController,
                        prefixIcon: Icons.lock,
                        obscureText: true,
                        suffixIcon: _obscurePassword ? Icons.visibility : Icons.visibility_off,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'الرجاء إدخال كلمة المرور';
                          }
                          return null;
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  BlocBuilder<AuthCubit, AuthCubitState>(
                    builder: (context, state) {
                      return CustomElevatedButton(
                        text: state.status == RequestStatus.loading ? 'جاري تسجيل الدخول...' : 'تسجيل الدخول',
                        onPressed: state.status == RequestStatus.loading
                            ? null
                            : () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthCubit>().login(
                                    _emailController.text,
                                    _passwordController.text,
                                  );
                                }
                              },
                        isLoading: state.status == RequestStatus.loading,
                      );
                    },
                  ),

                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppThemes.lightGreyColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'حسابات تجريبية:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildAccountInfo(
                          title: 'حساب المريض',
                          email: 'patient1@example.com',
                          password: 'patient123',
                          icon: Icons.person,
                        ),
                        const SizedBox(height: 8),
                        _buildAccountInfo(
                          title: 'حساب الطبيب',
                          email: 'doctor1@example.com',
                          password: 'doctor123',
                          icon: Icons.medical_services,
                        ),
                        const SizedBox(height: 8),
                        _buildAccountInfo(
                          title: 'حساب المسؤول',
                          email: 'admin@example.com',
                          password: 'admin123',
                          icon: Icons.admin_panel_settings,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      context.go('/register');
                    },
                    child: const Text(
                      'ليس لديك حساب؟ أنشئ حساب جديد',
                      style: TextStyle(color: AppThemes.primaryColor),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {
                      _showPasswordResetDialog(context);
                    },
                    child: const Text(
                      'نسيت كلمة المرور؟',
                      style: TextStyle(color: AppThemes.primaryColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showPasswordResetDialog(BuildContext context) {
    final emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('إعادة تعيين كلمة المرور'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'أدخل بريدك الإلكتروني لإرسال رابط إعادة تعيين كلمة المرور',
              ),
              const SizedBox(height: 16),
              CustomTextField(
                labelText: 'البريد الإلكتروني',
                controller: emailController,
                prefixIcon: Icons.email,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال البريد الإلكتروني';
                  }
                  return null;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('إلغاء'),
            ),
            TextButton(
              onPressed: () {
                if (emailController.text.isNotEmpty) {
                  // في تطبيق حقيقي، سيتم استدعاء دالة إعادة تعيين كلمة المرور في Cubit هنا
                  context.pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم إرسال رابط إعادة تعيين كلمة المرور'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              child: const Text('إرسال'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAccountInfo({
    required String title,
    required String email,
    required String password,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppThemes.primaryColor,
          size: 20,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'البريد: $email',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
              Text(
                'كلمة المرور: $password',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
