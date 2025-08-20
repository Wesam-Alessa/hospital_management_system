part of 'billing_cubit.dart';

abstract class BillingCubitState extends Equatable {
  const BillingCubitState();

  @override
  List<Object?> get props => [];
}

class BillingCubitInitial extends BillingCubitState {}

class BillingCubitLoading extends BillingCubitState {}

class BillingCubitLoaded extends BillingCubitState {
  final List<Map<String, dynamic>> bills;

  const BillingCubitLoaded({this.bills = const []});

  @override
  List<Object?> get props => [bills];
}

class BillingCubitOperationSuccess extends BillingCubitState {}

class BillingCubitError extends BillingCubitState {
  final String message;

  const BillingCubitError(this.message);

  @override
  List<Object?> get props => [message];
}
