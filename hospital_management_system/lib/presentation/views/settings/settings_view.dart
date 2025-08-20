import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/domain/cubits/app_cubit.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // تبديل الوضع الليلي
            Card(
              child: SwitchListTile(
                title: const Text('الوضع الليلي'),
                value: context.watch<AppCubit>().state.isDarkMode,
                onChanged: (value) {
                  context.read<AppCubit>().toggleTheme();
                },
              ),
            ),
            const SizedBox(height: 20),

            // اختيار اللغة
            Card(
              child: ListTile(
                title: const Text('تغيير اللغة'),
                trailing: const Icon(Icons.language),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('اختر اللغة'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            context.read<AppCubit>().changeLanguage('ar');
                          },
                          child: const Text('العربية'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            context.read<AppCubit>().changeLanguage('en');
                          },
                          child: const Text('English'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // تبديل حالة الاتصال
            Card(
              child: SwitchListTile(
                title: const Text('الاتصال بالإنترنت'),
                value: context.watch<AppCubit>().state.isConnected,
                onChanged: (value) {
                  context.read<AppCubit>().toggleConnection();
                },
                subtitle: Text(
                  context.watch<AppCubit>().state.isConnected
                      ? 'متصل بالإنترنت'
                      : 'غير متصل بالإنترنت',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
