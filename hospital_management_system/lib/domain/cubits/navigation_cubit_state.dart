part of 'navigation_cubit.dart';

class NavigationCubitState extends Equatable {
  const NavigationCubitState({
    this.currentRoute = '',
  });

  final String currentRoute;

  NavigationCubitState copyWith({
    String? currentRoute,
  }) {
    return NavigationCubitState(
      currentRoute: currentRoute ?? this.currentRoute,
    );
  }

  @override
  List<Object?> get props => [currentRoute];
}

class NavigationCubitInitial extends NavigationCubitState {
  const NavigationCubitInitial() : super();
}
