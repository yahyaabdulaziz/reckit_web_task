import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/trip_model.dart';

abstract class TripLocalDataSource {
  Future<List<TripModel>> getTrips();
}

class TripLocalDataSourceImpl implements TripLocalDataSource {
  @override
  Future<List<TripModel>> getTrips() async {
    try {
      final String response =
          await rootBundle.loadString('assets/trips_mock.json');
      final Map<String, dynamic> data = json.decode(response);
      final tripsResponse = TripsResponseModel.fromJson(data);
      return tripsResponse.trips;
    } catch (e) {
      throw Exception('Failed to load trips: $e');
    }
  }
}

