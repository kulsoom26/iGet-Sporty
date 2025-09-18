import 'package:get/get.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/utils/app_images.dart';

class PlayController extends GetxController {
  RxList<VenueModel> allVenues = <VenueModel>[].obs;
  RxList<VenueModel> filteredVenues = <VenueModel>[].obs;
  RxList<VenueModel> mySports = <VenueModel>[].obs;
  var selectedSport = 0.obs;
  var selectedExpertiseLevel = "Beginner".obs;
  var available = false.obs;

  final List<String> expertiseLevels = [
    'Beginner',
    'Amateur',
    'Intermediate',
    'Advanced'
  ];

  var selectedMainTab = "Scheduled".obs;
  var selectedStatusTab = "Ongoing".obs;

  @override
  void onInit() {
    super.onInit();

    allVenues.addAll([
      VenueModel(
        venueName: "Doubles ~ Regular",
        sportsCategories: [SportsModel(name: 'Cricket', icon: kCricketIcon)],
        venueImage: [kVenueImg],
        ownerName: "Ahad Mir",
        venueLocation: "bund road, near rahber travel, Lahore",
        pricePerPerson: 450,
        venueDistance: 2.5,
        dateTime: DateTime.parse("2023-09-19 07:20:00"),
        availableSpots: "03/04",
        rating: 4.5,
        gameStatus: "Ongoing",
        owner: OwnerModel(
          name: 'Ahmad',
          rating: 5.0,
          skillLevel: 'Intermediate',
          matchesPlayed: 20,
          wonMatches: 15,
          lostMatches: 5,
          imageUrl: kUserImg,
          sports: [
            SportsModel(name: 'Football', icon: kFootballIcon),
            SportsModel(name: 'Basketball', icon: kBasketBallIcon),
          ],
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ],
        ),
        otherPlayers: [
          OwnerModel(
            name: 'Player 1',
            rating: 4.8,
            skillLevel: 'Advanced',
            matchesPlayed: 30,
            wonMatches: 20,
            lostMatches: 10,
            sports: [SportsModel(name: 'Tennis', icon: kTennisIcon)],
            customerReviews: [],
            imageUrl: kUserImg,
          ),
          OwnerModel(
            name: 'Player 2',
            rating: 4.5,
            skillLevel: 'Intermediate',
            matchesPlayed: 25,
            wonMatches: 15,
            lostMatches: 10,
            sports: [SportsModel(name: 'Badminton', icon: kBedmintonIcon)],
            customerReviews: [],
            imageUrl: kUserImg1,
          ),
        ],
      ),
      VenueModel(
        venueName: "Doubles ~ Regular",
        sportsCategories: [SportsModel(name: 'Football', icon: kFootballIcon)],
        venueImage: [kVenueImg],
        ownerName: "Ahad Mir",
        venueLocation: "bund road, near rahber travel, Lahore",
        pricePerPerson: 450,
        venueDistance: 2.5,
        dateTime: DateTime.parse("2023-09-19 07:20:00"),
        availableSpots: "03/04",
        rating: 4.5,
        gameStatus: "Ongoing",
        owner: OwnerModel(
          name: 'Ahmad',
          rating: 5.0,
          skillLevel: 'Intermediate',
          matchesPlayed: 20,
          wonMatches: 15,
          lostMatches: 5,
          imageUrl: kUserImg,
          sports: [
            SportsModel(name: 'Football', icon: kFootballIcon),
            SportsModel(name: 'Basketball', icon: kBasketBallIcon),
          ],
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ],
        ),
        otherPlayers: [
          OwnerModel(
            name: 'Player 1',
            rating: 4.8,
            skillLevel: 'Advanced',
            matchesPlayed: 30,
            wonMatches: 20,
            lostMatches: 10,
            sports: [SportsModel(name: 'Tennis', icon: kTennisIcon)],
            customerReviews: [],
            imageUrl: kUserImg,
          ),
          OwnerModel(
            name: 'Player 2',
            rating: 4.5,
            skillLevel: 'Intermediate',
            matchesPlayed: 25,
            wonMatches: 15,
            lostMatches: 10,
            sports: [SportsModel(name: 'Badminton', icon: kBedmintonIcon)],
            customerReviews: [],
            imageUrl: kUserImg1,
          ),
        ],
      ),
      VenueModel(
        venueName: "7 a side - Football",
        sportsCategories: [SportsModel(name: 'Football', icon: kFootballIcon)],
        venueImage: [kVenueImg],
        ownerName: "Ahad Mir",
        venueLocation: "bund road, near rahber travel, Lahore",
        pricePerPerson: 450,
        venueDistance: 2.5,
        dateTime: DateTime.parse("2023-09-19 07:20:00"),
        availableSpots: "11/14",
        rating: 4.7,
        gameStatus: "Upcoming",
        owner: OwnerModel(
          name: 'Ahmad',
          rating: 5.0,
          skillLevel: 'Intermediate',
          matchesPlayed: 20,
          wonMatches: 15,
          lostMatches: 5,
          imageUrl: kUserImg,
          sports: [
            SportsModel(name: 'Football', icon: kFootballIcon),
            SportsModel(name: 'Basketball', icon: kBasketBallIcon),
          ],
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ],
        ),
        otherPlayers: [
          OwnerModel(
            name: 'Player 1',
            rating: 4.8,
            skillLevel: 'Advanced',
            matchesPlayed: 30,
            wonMatches: 20,
            lostMatches: 10,
            sports: [SportsModel(name: 'Tennis', icon: kTennisIcon)],
            customerReviews: [],
            imageUrl: kUserImg,
          ),
          OwnerModel(
            name: 'Player 2',
            rating: 4.5,
            skillLevel: 'Intermediate',
            matchesPlayed: 25,
            wonMatches: 15,
            lostMatches: 10,
            sports: [SportsModel(name: 'Badminton', icon: kBedmintonIcon)],
            customerReviews: [],
            imageUrl: kUserImg1,
          ),
        ],
      ),
      VenueModel(
        venueName: "Doubles ~ Regular",
        sportsCategories: [
          SportsModel(name: 'Badminton', icon: kBedmintonIcon)
        ],
        venueImage: [kVenueImg],
        ownerName: "Ahmad Ali",
        venueLocation: "bund road, near rahber travel, Lahore",
        pricePerPerson: 450,
        venueDistance: 2.5,
        dateTime: DateTime.parse("2023-08-10 20:00:00"),
        availableSpots: "04/04",
        rating: 4.3,
        gameStatus: "Played",
        owner: OwnerModel(
          name: 'Ahmad',
          rating: 5.0,
          skillLevel: 'Intermediate',
          matchesPlayed: 20,
          wonMatches: 15,
          lostMatches: 5,
          imageUrl: kUserImg,
          sports: [
            SportsModel(name: 'Football', icon: kFootballIcon),
            SportsModel(name: 'Basketball', icon: kBasketBallIcon),
          ],
          customerReviews: [
            ReviewModel(
              userName: "James Christin",
              dateTime: DateTime.now().subtract(const Duration(minutes: 24)),
              userImage: kUserImg,
              rating: 5.0,
              reviewDetail:
                  "I'm very impressed with the environment the venue is offering.",
            )
          ],
        ),
        otherPlayers: [
          OwnerModel(
            name: 'Player 1',
            rating: 4.8,
            skillLevel: 'Advanced',
            matchesPlayed: 30,
            wonMatches: 20,
            lostMatches: 10,
            sports: [SportsModel(name: 'Tennis', icon: kTennisIcon)],
            customerReviews: [],
            imageUrl: kUserImg,
          ),
          OwnerModel(
            name: 'Player 2',
            rating: 4.5,
            skillLevel: 'Intermediate',
            matchesPlayed: 25,
            wonMatches: 15,
            lostMatches: 10,
            sports: [SportsModel(name: 'Badminton', icon: kBedmintonIcon)],
            customerReviews: [],
            imageUrl: kUserImg1,
          ),
        ],
      ),
    ]);

    filterVenues();
  }

  void filterVenues() {
    if (selectedMainTab.value == "Scheduled") {
      filteredVenues.value = allVenues
          .where((venue) => venue.gameStatus == selectedStatusTab.value)
          .toList();
    } else if (selectedMainTab.value == "My Sports") {
      filteredVenues.value = mySports
          .where((venue) => venue.gameStatus == selectedStatusTab.value)
          .toList();
    } else if (selectedMainTab.value == "Other Sports") {
      filteredVenues.value = allVenues.where((venue) {
        return (venue.sportsCategories.any((sport) =>
                sport.name == sportsList[selectedSport.value].name)) &&
            (selectedExpertiseLevel.value == "Beginner" ||
                venue.owner!.skillLevel == selectedExpertiseLevel.value);
      }).toList();
    }
  }

  void joinGame(VenueModel venue) {
    mySports.add(venue);

    filterVenues();
  }

  void changeMainTab(String tab) {
    selectedMainTab.value = tab;
    filterVenues();
  }

  void changeStatusTab(String tab) {
    selectedStatusTab.value = tab;
    filterVenues();
  }

  void selectSport(int index) {
    selectedSport.value = index;
  }

  void changeExpertiseLevel(String level) {
    selectedExpertiseLevel.value = level;
    filterVenues();
  }
}
