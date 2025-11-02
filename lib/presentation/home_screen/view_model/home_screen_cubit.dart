import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/data_sources/trip_local_data_source.dart';
import '../../../data/repositories/trip_repository_impl.dart';
import '../../../domain/repositories/trip_repository.dart';
import 'home_screen_state.dart';

class HomeScreenCubit extends Cubit<HomeScreenState> {
  final TripRepository _repository;

  HomeScreenCubit({TripRepository? repository})
      : _repository = repository ??
            TripRepositoryImpl(
              localDataSource: TripLocalDataSourceImpl(),
            ),
        super(HomeScreenInitial()) {
    loadTrips();
  }

  Future<void> loadTrips() async {
    try {
      emit(HomeScreenLoading());
      final trips = await _repository.getTrips();
      emit(HomeScreenLoaded(trips));
    } catch (e) {
      emit(HomeScreenError(e.toString()));
    }
  }

  void refreshTrips() {
    loadTrips();
  }
}

