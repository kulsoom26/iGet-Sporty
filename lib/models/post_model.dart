import 'package:sporty_app/models/user_model.dart';

class StoryModel {
  final String id;
  final String? userId;
  final String userName;
  final String userImg;
  final bool isNewStory;
  String? imagePath;
  String? createdAt;

  StoryModel({
    required this.id,
    this.userId,
    required this.userName,
    required this.userImg,
    required this.isNewStory,
    this.imagePath,
    this.createdAt,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
        id: json['_id'],
        userId: json['user']['_id'],
        userName: json['user']['name'] ?? '',
        userImg: json['user']['profilePicture'] ?? '',
        isNewStory: json['active'] ?? false,
        imagePath: json['image'],
        createdAt: json['createdAt']);
  }
}

class CommentModel {
  final String id;
  final UserModel user;
  final String description;
  final List<dynamic> likes;
  final List<dynamic> replies;
  final String postId;
  final String createdAt;

  CommentModel(
      {required this.id,
      required this.user,
      required this.description,
      this.likes = const [],
      this.replies = const [],
      required this.postId,
      required this.createdAt});

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['_id'] ?? '',
      user: UserModel.fromJson(json['user']),
      description: json['description'] ?? '',
      likes: List<dynamic>.from(json['likes'] ?? []),
      replies: List<dynamic>.from(json['reply'] ?? []),
      postId: json['postID'] ?? '',
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'description': description,
      'likes': likes,
      'reply': replies,
      'postID': postId,
      'createdAt': createdAt,
    };
  }
}

class PostModel {
  final String id;
  final UserModel user;
  final List<dynamic> postImages;
  final String? postDescription;
  final List<dynamic>? hashtags;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<dynamic> likes;
  final List<dynamic> postComments;

  PostModel({
    required this.id,
    required this.user,
    required this.postImages,
    this.postDescription,
    this.hashtags,
    required this.createdAt,
    required this.updatedAt,
    required this.likes,
    required this.postComments,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
        id: json['_id'] ?? '',
        user: json['user'] == null
            ? UserModel()
            : UserModel.fromJson(json['user']),
        postImages: List<String>.from(json['image'] ?? []),
        postDescription: json['description'],
        hashtags: (json['hashtags'] != null)
            ? List<String>.from(json['hashtags'])
            : null,
        createdAt: DateTime.parse(
            json['createdAt'] ?? DateTime.now().toIso8601String()),
        updatedAt: DateTime.parse(
            json['updatedAt'] ?? DateTime.now().toIso8601String()),
        likes: List<dynamic>.from(json['likes'] ?? []),
        postComments: List<dynamic>.from(json['comment'] ?? [])
        //  (json['comment'] as List<dynamic>?)
        //         ?.map((comment) => CommentModel.fromJson(comment))
        //         .toList() ??
        //     [],
        );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'image': postImages,
      'description': postDescription,
      'hashtags': hashtags,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'likes': likes,
      'comment': postComments
      //postComments.map((comment) => comment.toJson()).toList(),
    };
  }
}
