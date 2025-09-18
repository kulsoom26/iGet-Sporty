import 'package:sporty_app/utils/app_images.dart';

class SportsModel {
  final String name;
  final String icon;

  SportsModel({required this.name, required this.icon});
}

final List<SportsModel> sportsList = [
  SportsModel(name: 'Cricket', icon: kCricketIcon),
  SportsModel(name: 'Football', icon: kFootballIcon),
  SportsModel(name: 'Basketball', icon: kBasketBallIcon),
  SportsModel(name: 'Tennis', icon: kTennisIcon),
  SportsModel(name: 'Badminton', icon: kBedmintonIcon),
  SportsModel(name: 'Chess', icon: kChessIcon),
  SportsModel(name: 'Snooker', icon: kSnookerIcon),
  SportsModel(name: 'Volleyball', icon: kVollyBallIcon),
  SportsModel(name: 'Gym', icon: kGymIcon),
  SportsModel(name: 'Swimming', icon: kSwimmingIcon),
  SportsModel(name: 'Table Tennis', icon: kTableTennisIcon),
  SportsModel(name: 'Gaming Zones', icon: kGamesIcon),
];
