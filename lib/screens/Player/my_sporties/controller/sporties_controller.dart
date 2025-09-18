import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/models/message_model.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/utils/app_images.dart';

class SportiesController extends GetxController {
  RxList<GroupModel> groups = <GroupModel>[].obs;
  RxList<GroupModel> filteredGroups = <GroupModel>[].obs;
  TextEditingController searchController = TextEditingController();
  RxString searchQuery = ''.obs;
  RxString skillLevel = ''.obs;
  RxString sortingType = ''.obs;
  RxList<String> appliedFilters = <String>[].obs;

  @override
  void onInit() {
    super.onInit();

    groups.addAll([
      GroupModel(
        groupName: 'Football Legends',
        groupImg: kUserImg2,
        groupType: 'Football',
        members: [
          MemberModel(userId: '001', userName: 'John Doe'),
          MemberModel(userId: '002', userName: 'Jane Doe'),
        ],
        groupMessages: [],
        lastMessage: MessageModel(
            message: 'Good game!',
            sender: 'John Doe',
            timestamp: DateTime.now()),
        owner: OwnerModel(
          name: 'Ahmad',
          rating: 5.0,
          skillLevel: 'Intermediate',
          matchesPlayed: 20,
          wonMatches: 15,
          lostMatches: 5,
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
      ),
      GroupModel(
        groupName: 'Champions United',
        groupImg: kUserImg1,
        groupType: 'Basketball',
        members: [
          MemberModel(userId: '003', userName: 'Michael Smith'),
          MemberModel(userId: '004', userName: 'Emily Davis'),
        ],
        groupMessages: [],
        lastMessage: MessageModel(
            message: 'See you next match!',
            sender: 'Emily Davis',
            timestamp: DateTime.now()),
        owner: OwnerModel(
            name: 'John',
            rating: 4.5,
            skillLevel: 'Advanced',
            matchesPlayed: 50,
            wonMatches: 40,
            lostMatches: 10,
            sports: [
              SportsModel(name: 'Basketball', icon: kBasketBallIcon),
              SportsModel(name: 'Tennis', icon: kTennisIcon),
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
            ]),
      ),
    ]);
    filteredGroups.value = groups;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;

    if (query.isEmpty) {
      filteredGroups.value = groups;
    } else {
      filteredGroups.value = groups
          .where((group) =>
              group.groupName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  void applyFilter() {
    filteredGroups.value = groups.where((group) {
      bool matchesSkill = group.owner!.skillLevel == skillLevel.value;
      return matchesSkill;
    }).toList();

    if (sortingType.value == 'Alphabetically') {
      filteredGroups.sort((a, b) => a.groupName.compareTo(b.groupName));
    }

    appliedFilters.clear();
    if (skillLevel.isNotEmpty) appliedFilters.add(skillLevel.value);
    if (sortingType.isNotEmpty) appliedFilters.add(sortingType.value);
  }

  void updateSkillLevel(String newLevel) {
    skillLevel.value = newLevel;
    applyFilter();
  }

  void updateSortingType(String newType) {
    sortingType.value = newType;
    applyFilter();
  }

  void removeFilter(String filter) {
    if (appliedFilters.contains(filter)) {
      if (filter == skillLevel.value) skillLevel.value = '';
      if (filter == sortingType.value) sortingType.value = '';
      applyFilter();
    }
  }
}
