import 'dart:io';

import 'package:sporty_app/models/booking_model.dart';

class MessageModel {
  final String sender;
  final String message;
  final DateTime timestamp;
  final bool isOffer;
  final BookingModel? bookingOffer;
  bool isRead;
  List<File>? images;
  File? audio;

  MessageModel({
    required this.sender,
    required this.message,
    required this.timestamp,
    this.isOffer = false,
    this.bookingOffer,
    this.isRead = true,
    this.images,
    this.audio,
  });
}

class Message {
  final String id;
  final String message;
  final Sender sender;
  final DateTime timestamp;
  final int version;

  Message({
    required this.id,
    required this.message,
    required this.sender,
    required this.timestamp,
    required this.version,
  });

  // Factory constructor to create a Message object from JSON
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['_id'],
      message: json['message'],
      sender: Sender.fromJson(json['sender']),
      timestamp: DateTime.parse(json['timestamp']),
      version: json['__v'],
    );
  }

  // Convert a Message object to JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'message': message,
      'sender': sender.toJson(),
      'timestamp': timestamp.toIso8601String(),
      '__v': version,
    };
  }
}

class Sender {
  final String id;
  final String name;

  Sender({
    required this.id,
    required this.name,
  });

  // Factory constructor to create a Sender object from JSON
  factory Sender.fromJson(Map<String, dynamic> json) {
    return Sender(
      id: json['_id'],
      name: json['name'],
    );
  }

  // Convert a Sender object to JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
    };
  }
}
