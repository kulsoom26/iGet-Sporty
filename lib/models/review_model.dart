class ReviewModel {
  final String userName;
  final DateTime dateTime;
  final String userImage;
  final double rating;
  final String reviewDetail;

  ReviewModel({
    required this.userName,
    required this.dateTime,
    required this.userImage,
    required this.rating,
    required this.reviewDetail,
  });

  // Factory constructor to create an instance from JSON
  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      userName: json['userName'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      userImage: json['userImage'] as String,
      rating: (json['star'] as num).toDouble(),
      reviewDetail: json['description'] as String,
    );
  }

  // Method to convert an instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'dateTime': dateTime.toIso8601String(),
      'userImage': userImage,
      'star': rating,
      'description': reviewDetail,
    };
  }
}
