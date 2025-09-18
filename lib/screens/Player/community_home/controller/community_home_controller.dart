import 'dart:developer';

import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/post_model.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/services/post_services.dart';
import 'package:sporty_app/services/story_services.dart';

class CommunityHomeController extends GetxController {
  var stories = <StoryModel>[].obs;
  var posts = <PostModel>[].obs;
  var cardViewPosts = <PostModel>[].obs;
  var isGroupViewActive = false.obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var errorMessage = ''.obs;
  var isLoadingStory = false.obs;
  var isErrorStory = false.obs;
  var errorMessageStory = ''.obs;
  final PlayerHomeController controller = Get.find();

  Future<void> fetchPosts() async {
    isLoading.value = true;
    isError.value = false;
    errorMessage.value = '';
    try {
      final response = await PostServices.getAllPosts();
      if (response['success'] == true && response['data']['success'] == true) {
        posts.value = (response['data']['data'] as List)
            .map((post) => PostModel.fromJson(post))
            .toList();
      } else {
        isError.value = true;
        errorMessage.value = response['message'] ?? 'Failed to fetch posts';
      }
    } catch (e) {
      isError.value = true;
      log('error ${e.toString()}');
      errorMessage.value = 'Something went wrong. Please try again later.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchStories() async {
    isLoadingStory.value = true;
    isErrorStory.value = false;
    errorMessageStory.value = '';
    try {
      final response = await StoryServices.viewAllStories();
      if (response['success'] == true) {
        stories.value = (response['stories'] as List)
            .map((story) => StoryModel.fromJson(story))
            .toList();
      } else {
        isErrorStory.value = true;
        errorMessageStory.value =
            response['message'] ?? 'Failed to fetch stories';
      }
    } catch (e) {
      isErrorStory.value = true;
      log('error ${e.toString()}');
      errorMessageStory.value = 'Something went wrong. Please try again later.';
    } finally {
      isLoadingStory.value = false;
    }
  }

  Future<void> toggleLike(PostModel post) async {
    final currentUserId = controller.userData.id;

    final isAlreadyLiked = post.likes.contains(currentUserId);
    if (isAlreadyLiked) {
      post.likes.remove(currentUserId);
    } else {
      post.likes.add(currentUserId!);
    }

    posts.refresh();

    try {
      await PostServices.toggleLikePost(post.id);
    } catch (e) {
      log('error ${e.toString()}');
      if (isAlreadyLiked) {
        post.likes.add(currentUserId!);
      } else {
        post.likes.remove(currentUserId);
      }
      posts.refresh();
      _handleError('Failed to toggle like on the post.');
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }

  void toggleGroupView() {
    isGroupViewActive.toggle();
  }

  String formatTimeAgo(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }

  Map<K, List<V>> groupBy<K, V>(Iterable<V> items, K Function(V) keySelector) {
    final Map<K, List<V>> map = {};
    for (var item in items) {
      final key = keySelector(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }
}
