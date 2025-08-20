// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_management_system/core/constants/app_themes.dart';
import 'package:hospital_management_system/core/utils/enums.dart';
import 'package:hospital_management_system/domain/cubits/rooms_cubit.dart';

class RoomsManagementView extends StatelessWidget {
  const RoomsManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RoomsCubit()..loadRooms(),
      child: const RoomsManagementViewContent(),
    );
  }
}

class RoomsManagementViewContent extends StatefulWidget {
  const RoomsManagementViewContent({super.key});

  @override
  State<RoomsManagementViewContent> createState() => _RoomsManagementViewState();
}

class _RoomsManagementViewState extends State<RoomsManagementViewContent> {
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الغرف'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<RoomsCubit>().loadRooms(),
          ),
        ],
      ),
      body: BlocBuilder<RoomsCubit, RoomsCubitState>(
        builder: (context, state) {
          if (state.status == RequestStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == RequestStatus.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'حدث خطأ: ${state.message}',
                    style: const TextStyle(color: AppThemes.errorColor),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<RoomsCubit>().loadRooms(),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          } else if (state.rooms.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.bed_outlined,
                    size: 64,
                    color: AppThemes.primaryColor,
                  ),
                  const SizedBox(height: 16),
                  const Text('لا توجد غرف مسجلة'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _showAddRoomDialog(context),
                    child: const Text('إضافة غرفة جديدة'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => context.read<RoomsCubit>().loadRooms(),
            child: ListView.builder(
              itemCount: state.rooms.length,
              itemBuilder: (context, index) {
                final room = state.rooms[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(room.name),
                    subtitle: Text(
                      'الطابق: ${room.floor} - النوع: ${room.type} - السعة: ${room.capacity} شخص',
                    ),
                    trailing: Chip(
                      label: Text(
                        room.isAvailable ? 'متوفرة' : 'محجوزة',
                        style: TextStyle(
                          color: room.isAvailable ? Colors.white : AppThemes.errorColor,
                        ),
                      ),
                      backgroundColor: room.isAvailable ? AppThemes.successColor : AppThemes.errorColor.withOpacity(0.2),
                    ),
                    onTap: () => _showRoomDetails(context, room),
                    onLongPress: () => _showRoomOptions(context, room),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddRoomDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddRoomDialog(BuildContext context) {
    // في تطبيق حقيقي، سيتم هنا فتح شاشة إضافة غرفة جديدة
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('سيتم فتح شاشة إضافة غرفة جديدة'),
        backgroundColor: AppThemes.primaryColor,
      ),
    );
  }

  void _showRoomDetails(BuildContext context, Room room) {
    // في تطبيق حقيقي، سيتم هنا فتح شاشة تفاصيل الغرفة
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(room.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('النوع: ${room.type}'),
            const SizedBox(height: 8),
            Text('الطابق: ${room.floor}'),
            const SizedBox(height: 8),
            Text('السعة: ${room.capacity} شخص'),
            const SizedBox(height: 8),
            Text('الحالة: ${room.isAvailable ? 'متوفرة' : 'محجوزة'}'),
            const SizedBox(height: 8),
            Text('الوصف: ${room.description}'),
            const SizedBox(height: 8),
            Text('آخر تحديث: ${room.lastUpdated.toLocal()}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showRoomOptions(context, room);
            },
            child: const Text('خيارات'),
          ),
        ],
      ),
    );
  }

  void _showRoomOptions(BuildContext context, Room room) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text('تعديل الغرفة'),
            onTap: () {
              Navigator.pop(context);
              // في تطبيق حقيقي، سيتم هنا فتح شاشة تعديل الغرفة
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('سيتم فتح شاشة تعديل الغرفة'),
                  backgroundColor: AppThemes.primaryColor,
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete),
            title: const Text('حذف الغرفة'),
            onTap: () {
              Navigator.pop(context);
              _confirmDeleteRoom(context, room);
            },
          ),
          ListTile(
            leading: const Icon(Icons.toggle_on),
            title: const Text('تغيير الحالة'),
            onTap: () {
              Navigator.pop(context);
              _confirmToggleAvailability(context, room);
            },
          ),
        ],
      ),
    );
  }

  void _confirmDeleteRoom(BuildContext context, Room room) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف الغرفة "${room.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // في تطبيق حقيقي، سيتم هنا استدعاء Cubit لحذف الغرفة
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('سيتم حذف الغرفة'),
                  backgroundColor: AppThemes.errorColor,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppThemes.errorColor),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  void _confirmToggleAvailability(BuildContext context, Room room) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد تغيير الحالة'),
        content: Text('هل أنت متأكد من تغيير حالة الغرفة "${room.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // في تطبيق حقيقي، سيتم هنا استدعاء Cubit لتغيير حالة الغرفة
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('سيتم تغيير حالة الغرفة'),
                  backgroundColor: AppThemes.primaryColor,
                ),
              );
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }
}
