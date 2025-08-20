part of 'resources_cubit.dart';

abstract class ResourcesCubitState extends Equatable {
  const ResourcesCubitState();

  @override
  List<Object?> get props => [];
}

class ResourcesCubitInitial extends ResourcesCubitState {}

class ResourcesCubitLoading extends ResourcesCubitState {}

class ResourcesCubitLoaded extends ResourcesCubitState {
  final List<Map<String, dynamic>> resources;

  const ResourcesCubitLoaded({this.resources = const []});

  @override
  List<Object?> get props => [resources];
}

class ResourcesCubitOperationSuccess extends ResourcesCubitState {}

class ResourcesCubitError extends ResourcesCubitState {
  final String message;

  const ResourcesCubitError(this.message);

  @override
  List<Object?> get props => [message];
}
