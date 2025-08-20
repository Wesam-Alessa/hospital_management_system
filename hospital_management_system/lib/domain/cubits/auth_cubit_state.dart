part of 'auth_cubit.dart';

class AuthCubitState extends Equatable {
  const AuthCubitState({
    this.status = RequestStatus.initial,
    this.isAuthenticated = false,
    this.message = '',
    this.user,
  });

  final RequestStatus status;
  final bool isAuthenticated;
  final String message;
  final UserModel? user;

  AuthCubitState copyWith({
    RequestStatus? status,
    bool? isAuthenticated,
    String? message,
    UserModel? user,
  }) {
    return AuthCubitState(
      status: status ?? this.status,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      message: message ?? this.message,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [status, isAuthenticated, message, user];
}

class AuthCubitInitial extends AuthCubitState {
  const AuthCubitInitial() : super();
}
