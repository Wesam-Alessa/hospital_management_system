import 'package:flutter/material.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppThemes.primaryColor,
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'د. أحمد محمد',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'طبيب استشاري',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            _buildInfoCard(
              title: 'البيانات الشخصية',
              children: [
                _buildInfoRow('الاسم', 'د. أحمد محمد'),
                _buildInfoRow('البريد الإلكتروني', 'ahmed@example.com'),
                _buildInfoRow('رقم الهاتف', '+966 50 123 4567'),
                _buildInfoRow('الرقم القومي', '1234567890123'),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              title: 'المعلومات المهنية',
              children: [
                _buildInfoRow('المسمى الوظيفي', 'طبيب استشاري'),
                _buildInfoRow('القسم', 'طب الأطفال'),
                _buildInfoRow('ساعات العمل', '8:00 ص - 4:00 م'),
                _buildInfoRow('الخبرة', '15 سنة'),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              title: 'تفضيلات الحساب',
              children: [
                _buildInfoRow('اللغة', 'العربية'),
                _buildInfoRow('الوضع الليلي', 'مفعل'),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // فتح شاشة تعديل الملف الشخصي
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'تعديل الملف الشخصي',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
