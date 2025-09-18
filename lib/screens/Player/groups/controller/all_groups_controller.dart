import 'dart:developer';

import 'package:get/get.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/services/group_services.dart';

class AllGroupsController extends GetxController {
  var groups = <Group>[].obs;
  var filteredGroups = <Group>[].obs;
  // var unreadGroups = <GroupModel>[].obs;
  final PlayerHomeController controller = Get.find();

  var selectedTab = "All".obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchGroups() async {
    isLoading.value = true;
    isError.value = false;
    errorMessage.value = '';

    try {
      final response = await GroupServices.viewMyGroups();
      if (response['success'] == true && response['group']['success'] == true) {
        groups.value = (response['group']['populatedGroups'] as List)
            .map((post) => Group.fromJson(post))
            .toList();
        filteredGroups.value = (response['group']['populatedGroups'] as List)
            .map((post) => Group.fromJson(post))
            .toList();
      } else {
        isError.value = true;
        errorMessage.value =
            response['group']['message'] ?? 'Failed to fetch groups';
      }
    } catch (e, stackTrace) {
      isError.value = true;
      log('error ${e.toString()} $stackTrace');
      errorMessage.value = 'Something went wrong. Please try again later.';
    } finally {
      isLoading.value = false;
    }
  }

  // void deleteGroup(GroupModel group) {
  //   groups.remove(group);
  //   filteredGroups.remove(group);
  //   filterGroups('');
  // }

  void filterGroups(String query) {
    // if (selectedTab.value == 'Unread') {
    //   //filterUnreadGroups();
    // } else if (query.isEmpty) {
    //   filteredGroups.assignAll(groups);
    // } else {
    filteredGroups.assignAll(
      groups
          .where(
              (group) => group.name.toLowerCase().contains(query.toLowerCase()))
          .toList(),
    );
    // }
  }

  // void filterUnreadGroups() {
  //   filteredGroups.assignAll(groups
  //       .where((group) => group.groupMessages.any((msg) => !msg.isRead))
  //       .toList());
  // }
}
