import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hospital_management_system/core/utils/enums.dart';

part 'rooms_cubit_state.dart';

class RoomsCubit extends Cubit<RoomsCubitState> {
  RoomsCubit() : super(const RoomsCubitInitial());

  // تحميل الغرف
  Future<void> loadRooms() async {
    emit(const RoomsCubitState(
      status: RequestStatus.loading,
      rooms: [],
      message: 'جاري تحميل بيانات الغرف...',
    ));

    try {
      // محاكاة عملية تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final mockRooms = [
        Room(
          id: '1',
          roomNumber: '101',
          name: 'غرفة خاصة - طوارئ',
          type: 'غرفة خاصة',
          department: 'طوارئ',
          floor: 'الطابق الأول',
          description: 'غرفة خاصة مجهزة بأحدث المعدات الطبية للحالات الطارئة',
          isAvailable: true,
          status: 'متاحة',
          capacity: 1,
          price: 200.0,
          lastUpdated: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        Room(
          id: '2',
          roomNumber: '102',
          name: 'غرفة مزدوجة - جراحة',
          type: 'غرفة مزدوجة',
          department: 'جراحة',
          floor: 'الطابق الأول',
          description: 'غرفة مزدوجة مخصصة لمرضى الجراحة مع إمكانية المراقبة المستمرة',
          isAvailable: false,
          status: 'محجوزة',
          capacity: 2,
          price: 150.0,
          lastUpdated: DateTime.now().subtract(const Duration(minutes: 30)),
        ),
        Room(
          id: '3',
          roomNumber: '201',
          name: 'جناح VIP - طب عام',
          type: 'جناح VIP',
          department: 'طب عام',
          floor: 'الطابق الثاني',
          description: 'جناح فاخر مع خدمات VIP وإطلالة رائعة على المدينة',
          isAvailable: true,
          status: 'متاحة',
          capacity: 1,
          price: 500.0,
          lastUpdated: DateTime.now().subtract(const Duration(hours: 1)),
        ),
        Room(
          id: '4',
          roomNumber: '202',
          name: 'غرفة عامة - أطفال',
          type: 'غرفة عامة',
          department: 'أطفال',
          floor: 'الطابق الثاني',
          description: 'غرفة عامة مخصصة للأطفال مع ديكور ملون ومرح',
          isAvailable: false,
          status: 'تحت الصيانة',
          capacity: 4,
          price: 100.0,
          lastUpdated: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];

      emit(RoomsCubitState(
        status: RequestStatus.loaded,
        rooms: mockRooms,
        message: 'تم تحميل بيانات الغرف بنجاح',
      ));
    } catch (e) {
      emit(RoomsCubitState(
        status: RequestStatus.error,
        rooms: [],
        message: 'حدث خطأ أثناء تحميل بيانات الغرف: ${e.toString()}',
      ));
    }
  }

  // إضافة غرفة جديدة
  Future<void> addRoom(Room room) async {
    emit(RoomsCubitState(
      status: RequestStatus.loading,
      rooms: state.rooms,
      message: 'جاري إضافة غرفة جديدة...',
    ));

    try {
      // محاكاة عملية الإضافة
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final newRoom = Room(
        id: '${state.rooms.length + 1}',
        roomNumber: room.roomNumber,
        name: room.name,
        type: room.type,
        department: room.department,
        floor: room.floor,
        description: room.description,
        isAvailable: room.isAvailable,
        status: room.status,
        capacity: room.capacity,
        price: room.price,
        lastUpdated: DateTime.now(),
      );

      emit(RoomsCubitState(
        status: RequestStatus.loaded,
        rooms: [...state.rooms, newRoom],
        message: 'تم إضافة الغرفة بنجاح',
      ));
    } catch (e) {
      emit(RoomsCubitState(
        status: RequestStatus.error,
        rooms: state.rooms,
        message: 'حدث خطأ أثناء إضافة الغرفة: ${e.toString()}',
      ));
    }
  }

  // تحديث غرفة
  Future<void> updateRoom(String roomId, Room updatedRoom) async {
    emit(RoomsCubitState(
      status: RequestStatus.loading,
      rooms: state.rooms,
      message: 'جاري تحديث بيانات الغرفة...',
    ));

    try {
      // محاكاة عملية التحديث
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedRooms = state.rooms.map((room) {
        return room.id == roomId ? updatedRoom.copyWith(id: roomId, lastUpdated: DateTime.now()) : room;
      }).toList();

      emit(RoomsCubitState(
        status: RequestStatus.loaded,
        rooms: updatedRooms,
        message: 'تم تحديث بيانات الغرفة بنجاح',
      ));
    } catch (e) {
      emit(RoomsCubitState(
        status: RequestStatus.error,
        rooms: state.rooms,
        message: 'حدث خطأ أثناء تحديث بيانات الغرفة: ${e.toString()}',
      ));
    }
  }

  // حذف غرفة
  Future<void> deleteRoom(String roomId) async {
    emit(RoomsCubitState(
      status: RequestStatus.loading,
      rooms: state.rooms,
      message: 'جاري حذف الغرفة...',
    ));

    try {
      // محاكاة عملية الحذف
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final filteredRooms = state.rooms.where((room) => room.id != roomId).toList();

      emit(RoomsCubitState(
        status: RequestStatus.loaded,
        rooms: filteredRooms,
        message: 'تم حذف الغرفة بنجاح',
      ));
    } catch (e) {
      emit(RoomsCubitState(
        status: RequestStatus.error,
        rooms: state.rooms,
        message: 'حدث خطأ أثناء حذف الغرفة: ${e.toString()}',
      ));
    }
  }

  // تغيير حالة الغرفة (متوفرة/محجوزة)
  Future<void> toggleRoomAvailability(String roomId) async {
    emit(RoomsCubitState(
      status: RequestStatus.loading,
      rooms: state.rooms,
      message: 'جاري تغيير حالة الغرفة...',
    ));

    try {
      // محاكاة عملية التغيير
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedRooms = state.rooms.map((room) {
        if (room.id == roomId) {
          final newAvailability = !room.isAvailable;
          final newStatus = newAvailability ? 'متاحة' : 'محجوزة';
          return room.copyWith(
            isAvailable: newAvailability,
            status: newStatus,
            lastUpdated: DateTime.now(),
          );
        }
        return room;
      }).toList();

      emit(RoomsCubitState(
        status: RequestStatus.loaded,
        rooms: updatedRooms,
        message: 'تم تغيير حالة الغرفة بنجاح',
      ));
    } catch (e) {
      emit(RoomsCubitState(
        status: RequestStatus.error,
        rooms: state.rooms,
        message: 'حدث خطأ أثناء تغيير حالة الغرفة: ${e.toString()}',
      ));
    }
  }

  // تحديث حالة الغرفة (متاحة/محجوزة/تحت الصيانة)
  Future<void> updateRoomStatus(String roomId, String newStatus) async {
    emit(RoomsCubitState(
      status: RequestStatus.loading,
      rooms: state.rooms,
      message: 'جاري تحديث حالة الغرفة...',
    ));

    try {
      // محاكاة عملية التحديث
      await Future.delayed(const Duration(seconds: 1));

      // في تطبيق حقيقي، سيتم استدعاء API هنا
      final updatedRooms = state.rooms.map((room) {
        if (room.id == roomId) {
          final isAvailable = newStatus == 'متاحة';
          return room.copyWith(
            status: newStatus,
            isAvailable: isAvailable,
            lastUpdated: DateTime.now(),
          );
        }
        return room;
      }).toList();

      emit(RoomsCubitState(
        status: RequestStatus.loaded,
        rooms: updatedRooms,
        message: 'تم تحديث حالة الغرفة بنجاح',
      ));
    } catch (e) {
      emit(RoomsCubitState(
        status: RequestStatus.error,
        rooms: state.rooms,
        message: 'حدث خطأ أثناء تحديث حالة الغرفة: ${e.toString()}',
      ));
    }
  }
}
