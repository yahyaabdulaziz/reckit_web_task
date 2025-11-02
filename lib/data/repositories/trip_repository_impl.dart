import '../../domain/entities/trip_entity.dart';
import '../../domain/repositories/trip_repository.dart';
import '../data_sources/trip_local_data_source.dart';

class TripRepositoryImpl implements TripRepository {
  final TripLocalDataSource localDataSource;

  TripRepositoryImpl({required this.localDataSource});

  @override
  Future<List<TripEntity>> getTrips() async {
    try {
      final trips = await localDataSource.getTrips();
      return trips;
    } catch (e) {
      throw Exception('Failed to get trips: $e');
    }
  }
}

