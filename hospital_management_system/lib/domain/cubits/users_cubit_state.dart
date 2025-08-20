part of 'users_cubit.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final bool isActive;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.isActive,
    required this.createdAt,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class UsersCubitState extends Equatable {
  const UsersCubitState({
    this.status = RequestStatus.initial,
    this.users = const [],
    this.message = '',
  });

  final RequestStatus status;
  final List<User> users;
  final String message;

  UsersCubitState copyWith({
    RequestStatus? status,
    List<User>? users,
    String? message,
  }) {
    return UsersCubitState(
      status: status ?? this.status,
      users: users ?? this.users,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, users, message];
}

class UsersCubitInitial extends UsersCubitState {
  const UsersCubitInitial() : super();
}
