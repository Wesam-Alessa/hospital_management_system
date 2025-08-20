import 'package:flutter/material.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';

class AdminDashboardView extends StatelessWidget {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة التحكم'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'مرحباً بك في لوحة التحكم',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildDashboardCard(
                    context,
                    title: 'إدارة الغرف',
                    icon: Icons.room,
                    color: AppThemes.primaryColor,
                    route: '/rooms',
                  ),
                  _buildDashboardCard(
                    context,
                    title: 'إدارة الموارد',
                    icon: Icons.inventory_2,
                    color: AppThemes.secondaryColor,
                    route: '/resources',
                  ),
                  _buildDashboardCard(
                    context,
                    title: 'إدارة المستخدمين',
                    icon: Icons.people,
                    color: AppThemes.accentColor,
                    route: '/users',
                  ),
                  _buildDashboardCard(
                    context,
                    title: 'إحصائيات النظام',
                    icon: Icons.analytics,
                    color: AppThemes.successColor,
                    route: '/statistics',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
