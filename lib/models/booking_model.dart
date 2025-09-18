import 'package:sporty_app/models/sports_model.dart';

class BookingModel {
  final String userName;
  final String userImg;
  final List<SportsModel> sports;
  final String date;
  final String timeSlot;
  int totalAmount;

  BookingModel({
    required this.userName,
    required this.userImg,
    required this.sports,
    required this.date,
    required this.timeSlot,
    required this.totalAmount,
  });
}
