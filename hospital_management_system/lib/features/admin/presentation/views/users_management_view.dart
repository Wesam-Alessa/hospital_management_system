import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/domain/cubits/users_cubit.dart';

class UsersManagementView extends StatelessWidget {
  const UsersManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UsersCubit()..loadUsers(),
      child: const UsersManagementViewContent(),
    );
  }
}

class UsersManagementViewContent extends StatelessWidget {
  const UsersManagementViewContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة المستخدمين'),
        centerTitle: true,
      ),
      body: BlocBuilder<UsersCubit, UsersCubitState>(
        builder: (context, state) {
          if (state.status == RequestStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == RequestStatus.error) {
            return Center(
              child: Text(
                'حدث خطأ: ${state.message}',
                style: const TextStyle(color: AppThemes.errorColor),
              ),
            );
          } else if (state.users.isEmpty) {
            return const Center(
              child: Text('لا توجد مستخدمين مسجلين'),
            );
          }

          return ListView.builder(
            itemCount: state.users.length,
            itemBuilder: (context, index) {
              final user = state.users[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(user.name[0].toUpperCase()),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                  trailing: Chip(
                    label: Text(user.role),
                    backgroundColor: _getRoleColor(user.role),
                  ),
                  onTap: () {
                    // فتح تفاصيل المستخدم
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // فتح شاشة إضافة مستخدم جديد
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return AppThemes.primaryColor;
      case 'doctor':
        return AppThemes.secondaryColor;
      case 'nurse':
        return AppThemes.accentColor;
      case 'receptionist':
        return AppThemes.successColor;
      default:
        return Colors.grey;
    }
  }
}
