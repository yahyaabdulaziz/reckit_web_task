import '../../../domain/entities/trip_entity.dart';

abstract class HomeScreenState {}

class HomeScreenInitial extends HomeScreenState {}

class HomeScreenLoading extends HomeScreenState {}

class HomeScreenLoaded extends HomeScreenState {
  final List<TripEntity> trips;

  HomeScreenLoaded(this.trips);
}

class HomeScreenError extends HomeScreenState {
  final String message;

  HomeScreenError(this.message);
}

