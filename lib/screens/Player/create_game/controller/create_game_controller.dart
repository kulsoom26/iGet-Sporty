import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/booking_model.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';

class CreateGameController extends GetxController {
  var selectedSports = <SportsModel>[].obs;
  var selectedGameType = ''.obs;
  var selectedPlayerSkill = ''.obs;
  var selectedVenue = ''.obs;
  var formattedDate = ''.obs;
  var formattedTime = ''.obs;
  var venues = <VenueModel>[].obs;
  var detailsController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadVenues();
  }

  void loadVenues() {
    venues.assignAll([
      VenueModel(
        venueName: "7 a side - Football",
        sportsCategories: [
          SportsModel(name: 'Football', icon: kFootballIcon),
          SportsModel(name: 'Basketball', icon: kBasketBallIcon),
          SportsModel(name: 'Badminton', icon: kBedmintonIcon),
        ],
        venueImage: [kVenueImg1],
        ownerName: 'Ahad Mir',
        venueLocation: 'Cavalry Ground, Lahore',
        pricePerPerson: 450,
        venueDistance: 2.5,
        dateTime: DateTime(2023, 9, 19, 7, 20),
        availableSpots: '11/14',
        rating: 5.0,
        pricePerHour: 5000,
        operatingHours: "8:00 AM - 8:00 PM",
        customerReviews: [
          ReviewModel(
            userName: "James Christin",
            dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
            userImage: kUserImg,
            rating: 5.0,
            reviewDetail:
                "I'm very impressed with the environment the venue is offering.",
          ),
          ReviewModel(
            userName: "John Christin",
            dateTime: DateTime.now().subtract(const Duration(minutes: 10)),
            userImage: kUserImg,
            rating: 5.0,
            reviewDetail:
                "I'm very impressed with the environment the venue is offering.",
          )
        ],
      ),
      VenueModel(
          venueName: "Cricket 11 vs 11",
          sportsCategories: [
            SportsModel(name: 'Cricket', icon: kCricketIcon),
            SportsModel(name: 'Tennis', icon: kTennisIcon),
            SportsModel(name: 'Swimming', icon: kSwimmingIcon),
          ],
          venueImage: [kVenueImg1],
          ownerName: 'Bilal Khan',
          venueLocation: 'Gulberg, Lahore',
          pricePerPerson: 350,
          venueDistance: 3.0,
          dateTime: DateTime(2023, 9, 21, 9, 00),
          availableSpots: '8/11',
          rating: 5.0,
          pricePerHour: 5000,
          operatingHours: "7:00 AM - 8:00 PM",
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 18)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ]),
      VenueModel(
          venueName: "Tennis Doubles",
          sportsCategories: [SportsModel(name: 'Tennis', icon: kTennisIcon)],
          venueImage: [kVenueImg1],
          ownerName: 'Ayesha Shah',
          venueLocation: 'Johar Town, Lahore',
          pricePerPerson: 150,
          venueDistance: 4.0,
          dateTime: DateTime(2023, 9, 22, 18, 00),
          availableSpots: '4/4',
          rating: 5.0,
          pricePerHour: 5000,
          operatingHours: "9:00 AM - 9:00 PM",
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 10)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ]),
      VenueModel(
          venueName: "Basketball 3v3",
          sportsCategories: [
            SportsModel(name: 'Basketball', icon: kBasketBallIcon)
          ],
          venueImage: [kVenueImg1],
          ownerName: 'Usman Raza',
          venueLocation: 'Model Town, Lahore',
          pricePerPerson: 200,
          venueDistance: 3.5,
          dateTime: DateTime(2023, 9, 20, 16, 00),
          availableSpots: '6/6',
          rating: 4.0,
          pricePerHour: 5000,
          operatingHours: "7:00 AM - 8:00 PM",
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 30)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ]),
      VenueModel(
          venueName: "Swimming Pool Tournament",
          sportsCategories: [
            SportsModel(name: 'Swimming', icon: kSwimmingIcon)
          ],
          venueImage: [kVenueImg1],
          ownerName: 'Kiran Khan',
          venueLocation: 'Defense, Lahore',
          pricePerPerson: 300,
          venueDistance: 2.0,
          dateTime: DateTime(2023, 9, 25, 9, 30),
          availableSpots: '10/12',
          rating: 4.0,
          pricePerHour: 5000,
          operatingHours: "8:00 AM - 8:00 PM",
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ]),
      VenueModel(
          venueName: "Snooker Championship",
          sportsCategories: [SportsModel(name: 'Snooker', icon: kSnookerIcon)],
          venueImage: [kVenueImg1],
          ownerName: 'Farhan Ali',
          venueLocation: 'Shadman, Lahore',
          pricePerPerson: 100,
          venueDistance: 2.2,
          dateTime: DateTime(2023, 9, 27, 12, 00),
          availableSpots: '5/8',
          rating: 5.0,
          pricePerHour: 5000,
          operatingHours: "7:00 AM - 8:00 PM",
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ]),
      VenueModel(
          venueName: "Badminton Doubles",
          sportsCategories: [
            SportsModel(name: 'Badminton', icon: kBedmintonIcon)
          ],
          venueImage: [kVenueImg1],
          ownerName: 'Sana Khan',
          venueLocation: 'Garden Town, Lahore',
          pricePerPerson: 200,
          venueDistance: 1.8,
          dateTime: DateTime(2023, 9, 24, 19, 00),
          availableSpots: '3/4',
          rating: 5.0,
          pricePerHour: 5000,
          operatingHours: "7:00 AM - 8:00 PM",
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ]),
    ]);
  }

  void toggleSportSelection(SportsModel sport) {
    if (selectedSports.contains(sport)) {
      selectedSports.remove(sport);
    } else {
      selectedSports.add(sport);
    }
  }

  void setGameType(String gameType) {
    selectedGameType.value = gameType;
  }

  void setPlayerSkill(String playerSkill) {
    selectedPlayerSkill.value = playerSkill;
  }

  void updateDateTime(DateTime dateTime) {
    formattedDate.value = DateFormat('dd-MMM-yyyy').format(dateTime);
    formattedTime.value = DateFormat('h:mm a').format(dateTime);
  }

  void submit() {
    if (selectedSports.isEmpty ||
        selectedGameType.isEmpty ||
        selectedPlayerSkill.isEmpty ||
        selectedVenue.isEmpty ||
        formattedDate.isEmpty ||
        formattedTime.isEmpty ||
        detailsController.text.isEmpty) {
      showCustomSnackbar(
        'Validation Error',
        'Please fill in all fields.',
      );
      return;
    }
    final booking = BookingModel(
      userName: 'James Christian',
      userImg: kUserImg,
      sports: selectedSports,
      date: formattedDate.value,
      timeSlot: formattedTime.value,
      totalAmount: 5000,
    );
    Get.toNamed(kChatScreenScreenRoute,
        arguments: {'booking': booking, 'isOwner': false});
  }
}
