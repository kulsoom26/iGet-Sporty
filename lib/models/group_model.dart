import 'package:sporty_app/models/message_model.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/models/sports_model.dart';

class Group {
  final String id;
  final String name;
  final List<String> members;
  final List<Message> chat;
  final String creator;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;
  final String? image; // Nullable image parameter

  Group({
    required this.id,
    required this.name,
    required this.members,
    required this.chat,
    required this.creator,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
    this.image, // Initialize the image parameter
  });

  // Factory constructor to create a Group object from JSON
  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['_id'],
      name: json['name'],
      members: List<String>.from(json['members']),
      chat:
          (json['chat'] as List).map((chat) => Message.fromJson(chat)).toList(),
      creator: json['creator'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      version: json['__v'],
      image: json['image'] ?? "", // Handle the image parameter
    );
  }

  // Convert a Group object to JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'members': members,
      'chat': chat,
      'creator': creator,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': version,
      'image': image, // Include the image if it's not null
    };
  }
}

class GroupModel {
  String groupName;
  String groupImg;
  String groupType;
  List<MemberModel> members;
  List<MessageModel> groupMessages;
  MessageModel lastMessage;
  OwnerModel? owner;

  GroupModel({
    required this.groupName,
    required this.groupImg,
    required this.groupType,
    required this.members,
    required this.groupMessages,
    required this.lastMessage,
    this.owner,
  });
}

class MemberModel {
  String userName;
  String userId;

  MemberModel({
    required this.userId,
    required this.userName,
  });
}

class OwnerModel {
  String name;
  double rating;
  String skillLevel;
  int matchesPlayed;
  int wonMatches;
  int lostMatches;
  List<SportsModel> sports;
  final List<ReviewModel>? customerReviews;
  String? imageUrl;

  OwnerModel({
    required this.name,
    required this.rating,
    required this.skillLevel,
    required this.matchesPlayed,
    required this.wonMatches,
    required this.lostMatches,
    required this.sports,
    this.customerReviews,
    this.imageUrl,
  });
}
