import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/models/venue_model.dart';

class RequestModel {
  String status;
  String id;
  DateTime date;
  String timeFrom;
  String timeTo;
  UserModel player;
  Venue venue;
  DateTime createdAt;
  DateTime updatedAt;

  RequestModel({
    required this.status,
    required this.id,
    required this.date,
    required this.timeFrom,
    required this.timeTo,
    required this.player,
    required this.venue,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      status: json['status'],
      id: json['_id'],
      date: DateTime.parse(json['date']),
      timeFrom: json['timeFrom'],
      timeTo: json['timeTo'],
      player: UserModel.fromJson(json['player']),
      venue: Venue.fromJson(json['Venue']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      '_id': id,
      'date': date.toIso8601String(),
      'timeFrom': timeFrom,
      'timeTo': timeTo,
      'player': player.toJson(),
      'Venue': venue.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

class Player {
  String id;
  String name;
  String? image;

  Player({
    required this.id,
    required this.name,
    this.image,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['_id'],
      name: json['name'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'image': image,
    };
  }
}
