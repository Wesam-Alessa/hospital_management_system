part of 'rooms_cubit.dart';

class Room {
  final String id;
  final String roomNumber;
  final String name;
  final String type;
  final String department;
  final String floor;
  final String description;
  final bool isAvailable;
  final String status;
  final int capacity;
  final double price;
  final DateTime lastUpdated;

  Room({
    required this.id,
    required this.roomNumber,
    required this.name,
    required this.type,
    required this.department,
    required this.floor,
    required this.description,
    required this.isAvailable,
    required this.status,
    required this.capacity,
    required this.price,
    required this.lastUpdated,
  });

  Room copyWith({
    String? id,
    String? roomNumber,
    String? name,
    String? type,
    String? department,
    String? floor,
    String? description,
    bool? isAvailable,
    String? status,
    int? capacity,
    double? price,
    DateTime? lastUpdated,
  }) {
    return Room(
      id: id ?? this.id,
      roomNumber: roomNumber ?? this.roomNumber,
      name: name ?? this.name,
      type: type ?? this.type,
      department: department ?? this.department,
      floor: floor ?? this.floor,
      description: description ?? this.description,
      isAvailable: isAvailable ?? this.isAvailable,
      status: status ?? this.status,
      capacity: capacity ?? this.capacity,
      price: price ?? this.price,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class RoomsCubitState extends Equatable {
  const RoomsCubitState({
    this.status = RequestStatus.initial,
    this.rooms = const [],
    this.message = '',
  });

  final RequestStatus status;
  final List<Room> rooms;
  final String message;

  RoomsCubitState copyWith({
    RequestStatus? status,
    List<Room>? rooms,
    String? message,
  }) {
    return RoomsCubitState(
      status: status ?? this.status,
      rooms: rooms ?? this.rooms,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, rooms, message];
}

class RoomsCubitInitial extends RoomsCubitState {
  const RoomsCubitInitial() : super();
}
