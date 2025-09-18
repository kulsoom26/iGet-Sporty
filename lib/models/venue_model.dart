import 'package:get/get.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/models/sports_model.dart';

class Venue {
  final String? venueName;
  final String? venueLocation;
  final List<String>? sportsCategories;
  final List<String>? facilities;
  final List<String>? venueImage;
  final double? pricePerHour;
  final List<ReviewModel>? customerReviews;
  final List<dynamic>? booking;
  final String? ownerId;
  final String? id;
  final int? version;
  RxBool isFavourite;

  Venue({
    this.venueName,
    this.venueLocation,
    this.sportsCategories,
    this.facilities,
    this.venueImage,
    this.pricePerHour,
    this.customerReviews,
    this.booking,
    this.ownerId,
    this.id,
    this.version,
    bool isFavourite = false,
  }) : isFavourite = isFavourite.obs;

  factory Venue.fromJson(Map<String, dynamic> json) {
    return Venue(
      venueName: json['name'],
      venueLocation: json['location'],
      sportsCategories:
          json['sports'] != null ? List<String>.from(json['sports']) : null,
      facilities: json['facilities'] != null
          ? List<String>.from(json['facilities'])
          : null,
      venueImage:
          json['images'] != null ? List<String>.from(json['images']) : null,
      pricePerHour: json['pricePerHour'] != null
          ? (json['pricePerHour'] as num).toDouble()
          : null,
      customerReviews: json['reviews'] != null
          ? (json['reviews'] as List<dynamic>)
              .map((review) => ReviewModel.fromJson(review))
              .toList()
          : null,
      booking: json['booking'] as List<dynamic>?,
      ownerId: json['user'],
      id: json['_id'],
      version: json['__v'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': venueName,
      'location': venueLocation,
      'sports': sportsCategories,
      'facilities': facilities,
      'images': venueImage,
      'pricePerHour': pricePerHour,
      'reviews': customerReviews?.map((review) => review.toJson()).toList(),
      'booking': booking,
      'user': ownerId,
      '_id': id,
      '__v': version,
    };
  }
}

class VenueModel {
  final String venueName;
  final List<SportsModel> sportsCategories;
  final List<String> venueImage;
  final String ownerName;
  final String venueLocation;
  final double pricePerPerson;
  final String? gameStatus;
  final double venueDistance;
  final DateTime dateTime;
  final String availableSpots;
  final double rating;
  RxBool isFavourite;
  final double? pricePerHour;
  final String? operatingHours;
  final List<ReviewModel>? customerReviews;
  OwnerModel? owner;
  final List<OwnerModel>? otherPlayers;
  final List<String>? facilities;

  VenueModel({
    required this.venueName,
    required this.sportsCategories,
    required this.venueImage,
    required this.ownerName,
    required this.venueLocation,
    this.gameStatus,
    required this.pricePerPerson,
    required this.venueDistance,
    required this.dateTime,
    required this.availableSpots,
    required this.rating,
    this.pricePerHour,
    this.operatingHours,
    this.customerReviews,
    this.owner,
    this.otherPlayers,
    this.facilities,
    bool isFavourite = false,
  }) : isFavourite = isFavourite.obs;
}


class VenueModelPlayer {
  String id = "";
  String name = "Unknown";
  String location = "";
  List<String> sports = <String>[];
  List<String> facilities = <String>[];
  List<String> images = <String>[];
  int pricePerHour = 0;
  List<String> reviews = <String>[];
  List<String> booking = <String>[];
  String user = "";
  int version = 0;
  double rating = 0.0;

  VenueModelPlayer.empty();

  VenueModelPlayer({
    required this.id,
    required this.name,
    required this.location,
    required this.sports,
    required this.facilities,
    required this.images,
    required this.pricePerHour,
    required this.reviews,
    required this.booking,
    required this.user,
    required this.version,
    required this.rating,
  });

  VenueModelPlayer copyWith({
    String? id,
    String? name,
    String? location,
    List<String>? sports,
    List<String>? facilities,
    List<String>? images,
    int? pricePerHour,
    List<String>? reviews,
    List<String>? booking,
    String? user,
    int? version,
    double? rating,
  }) {
    return VenueModelPlayer(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      sports: sports ?? this.sports,
      facilities: facilities ?? this.facilities,
      images: images ?? this.images,
      pricePerHour: pricePerHour ?? this.pricePerHour,
      reviews: reviews ?? this.reviews,
      booking: booking ?? this.booking,
      user: user ?? this.user,
      version: version ?? this.version,
      rating: rating ?? this.rating,
    );
  }

  VenueModelPlayer.fromJson(Map<String, dynamic> json) {
    id = json["_id"] ?? "";
    name = json["name"] ?? "Unknown";
    location = json["location"] ?? "";
    if (json["sports"] is List) {
      for (var sport in json["sports"]) {
        if (sport is String) {
          sports.add(sport);
        }
      }
    }
    if (json["facilities"] is List) {
      for (var facility in json["facilities"]) {
        if (facility is String) {
          facilities.add(facility);
        }
      }
    }
    if (json["images"] is List) {
      for (var image in json["images"]) {
        if (image is String) {
          images.add(image);
        }
      }
    }
    pricePerHour = json["pricePerHour"] is int
        ? json["pricePerHour"]
        : int.tryParse(json["pricePerHour"].toString()) ?? 0;
    if (json["reviews"] is List) {
      for (var review in json["reviews"]) {
        if (review is String) {
          reviews.add(review);
        }
      }
    }
    if (json["booking"] is List) {
      for (var book in json["booking"]) {
        if (book is String) {
          booking.add(book);
        }
      }
    }
    user = json["user"] ?? "";
    version = json["__v"] is int
        ? json["__v"]
        : int.tryParse(json["__v"].toString()) ?? 0;
    rating = json["rating"] is double
        ? json["rating"]
        : double.tryParse(json["rating"].toString()) ?? 0;
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "location": location,
      "sports": sports,
      "facilities": facilities,
      "images": images,
      "pricePerHour": pricePerHour,
      "reviews": reviews,
      "booking": booking,
      "user": user,
      "__v": version,
      "rating": rating,
    };
  }

  @override
  String toString() {
    return 'VenueModelPlayer{id: $id, name: $name, location: $location, sports: $sports, facilities: $facilities, images: $images, pricePerHour: $pricePerHour, reviews: $reviews, booking: $booking, user: $user, version: $version, rating: $rating}';
  }


  List<SportsModel> get sportsWithIcons {
    return sports.map((sportName) {
      final sport = sportsList.firstWhere(
        (element) => element.name.toLowerCase() == sportName.toLowerCase(),
        orElse: () => SportsModel(name: sportName, icon: ''),
      );
      return sport;
    }).toList();
  }
}

