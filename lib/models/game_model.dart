import 'package:sporty_app/models/user_model.dart';

class GameModel {
  final String id;
  final String gameName;
  final String sport;
  final List<TeamMember> team1;
  final List<TeamMember> team2;
  final Booking booking;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;

  GameModel({
    required this.id,
    required this.gameName,
    required this.sport,
    required this.team1,
    required this.team2,
    required this.booking,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      id: json['_id'],
      gameName: json['gameName'],
      sport: json['sport'],
      team1: (json['team1'] as List)
          .map((member) => TeamMember.fromJson(member))
          .toList(),
      team2: (json['team2'] as List)
          .map((member) => TeamMember.fromJson(member))
          .toList(),
      booking: Booking.fromJson(json['booking']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      version: json['__v'],
    );
  }
}

class TeamMember {
  final String id;
  final String? name;

  TeamMember({
    required this.id,
    this.name,
  });

  factory TeamMember.fromJson(Map<String, dynamic> json) {
    return TeamMember(
      id: json['_id'],
      name: json['name'],
    );
  }
}

class Booking {
  final String id;
  final int totalPrice;
  final String bookingTimeFrom;
  final String bookingTimeTo;
  final String bookingDate;
  final Venue venue;

  Booking({
    required this.id,
    required this.totalPrice,
    required this.bookingTimeFrom,
    required this.bookingTimeTo,
    required this.bookingDate,
    required this.venue,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['_id'],
      totalPrice: json['totalPrice'],
      bookingTimeFrom: json['bookingTimeFrom'],
      bookingTimeTo: json['bookingTimeTo'],
      bookingDate: json['bookingDate'],
      venue: Venue.fromJson(json['venue']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'totalPrice': totalPrice,
      'bookingTimeFrom': bookingTimeFrom,
      'bookingTimeTo': bookingTimeTo,
      'bookingDate': bookingDate,
      'venue': venue.toJson(),
    };
  }
}

class Venue {
  final String? venueName;
  final String? venueLocation;
  final List<String>? venueImage;
  final double? pricePerHour;
  final UserModel? user;
  final String? id;

  Venue({
    this.venueName,
    this.venueLocation,
    this.venueImage,
    this.pricePerHour,
    this.user,
    this.id,
  });

  factory Venue.fromJson(Map<String, dynamic> json) {
    return Venue(
      venueName: json['name'],
      venueLocation: json['location'],
      venueImage:
          json['images'] != null ? List<String>.from(json['images']) : null,
      pricePerHour: json['pricePerHour'] != null
          ? (json['pricePerHour'] as num).toDouble()
          : null,
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': venueName,
      'location': venueLocation,
      'images': venueImage,
      'pricePerHour': pricePerHour,
      'user': user,
      '_id': id,
    };
  }
}
