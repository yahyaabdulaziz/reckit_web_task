import '../../domain/entities/trip_entity.dart';

class TripModel extends TripEntity {
  TripModel({
    required super.id,
    required super.status,
    required super.title,
    required super.dates,
    required super.participants,
    required super.unfinishedTasks,
    required super.coverImage,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'] as String,
      status: json['status'] as String,
      title: json['title'] as String,
      dates: TripDates(
        start: json['dates']['start'] as String,
        end: json['dates']['end'] as String,
      ),
      participants: (json['participants'] as List)
          .map((p) => Participant(
                name: p['name'] as String,
                avatarUrl: p['avatar_url'] as String,
              ))
          .toList(),
      unfinishedTasks: json['unfinished_tasks'] as int,
      coverImage: json['cover_image'] as String,
    );
  }
}

class TripsResponseModel {
  final List<TripModel> trips;

  TripsResponseModel({required this.trips});

  factory TripsResponseModel.fromJson(Map<String, dynamic> json) {
    return TripsResponseModel(
      trips: (json['trips'] as List)
          .map((t) => TripModel.fromJson(t as Map<String, dynamic>))
          .toList(),
    );
  }
}

