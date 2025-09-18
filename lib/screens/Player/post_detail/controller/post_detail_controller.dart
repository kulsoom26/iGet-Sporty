import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/post_model.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/services/post_services.dart';

class PostDetailController extends GetxController {
  late String id;
  var post = PostModel(
      id: '',
      user: UserModel(),
      postImages: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      likes: [],
      postComments: []).obs;

  var postComments = <CommentModel>[].obs;

  final TextEditingController commentController = TextEditingController();
  var currentImageIndex = 0.obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var errorMessage = ''.obs;
  var isLoadingComment = false.obs;
  var replyingToCommentId = ''.obs;
  final PlayerHomeController homeController = Get.find();

  Future<void> getSpecificPost() async {
    isLoading.value = true;
    isError.value = false;
    errorMessage.value = '';
    try {
      final response = await PostServices.getSpecificPost(id);
      if (response['success'] == true) {
        post.value = PostModel.fromJson(response['data']['post'][0]);
        postComments.value = (response['data']['post'][0]['comment'] as List)
            .map((comment) => CommentModel.fromJson(comment))
            .toList();

        log('Post fetched successfully: ${response['data']['post'][0]}');
      } else {
        isError.value = true;
        errorMessage.value = response['message'] ?? 'Failed to fetch post';
      }
    } catch (e, stackTrace) {
      isError.value = true;
      log('Error fetching post: ${e.toString()} $stackTrace');
      errorMessage.value = 'Something went wrong. Please try again later.';
    } finally {
      isLoading.value = false;
    }
  }

  void updateImageIndex(int index) {
    currentImageIndex.value = index;
  }

  void setReplyingTo(String commentId) {
    replyingToCommentId.value = commentId;
    update();
  }

  void clearReplyingTo() {
    replyingToCommentId.value = '';
    update();
  }

  Future<void> addComment() async {
    if (commentController.text.isEmpty) {
      showCustomSnackbar(
        'Error',
        'Comment cannot be empty',
      );
      return;
    }

    isLoadingComment.value = true;
    final String desc = commentController.text;
    commentController.clear();
    try {
      final body = {"description": desc, "likes": [], "reply": []};

      final response = await PostServices.commentPost(body, post.value.id);

      if (response['success'] == true &&
          response['data']['status'] == 'success') {
        final commentData = response['data']['comment'];
        final Map<String, dynamic> comment = {
          '_id': commentData['_id'],
          'user': {
            '_id': commentData['user'],
            'profilePicture': homeController.userData.profilePicture!,
            'name': homeController.userData.name,
          },
          'description': commentData['description'],
          'postID': commentData['postID'],
          'createdAt': commentData['createdAt'],
          'likes': commentData['likes'],
          'reply': commentData['reply'],
        };

        postComments.add(CommentModel.fromJson(comment));

        clearReplyingTo();
        refresh();
      } else {
        throw Exception(response['message'] ?? 'Failed to add comment');
      }
    } catch (e) {
      log('error ${e.toString()}');
      showCustomSnackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoadingComment.value = false;
    }
  }

  Future<void> toggleLikeOnComment(String commentId) async {
    final currentUserId = homeController.userData.id;

    final commentIndex =
        postComments.indexWhere((comment) => comment.id == commentId);
    if (commentIndex == -1) return; // Comment not found

    final comment = postComments[commentIndex];

    final isAlreadyLiked =
        comment.likes.any((like) => like['_id'] == currentUserId);

    if (isAlreadyLiked) {
      comment.likes.removeWhere((like) => like['_id'] == currentUserId);
    } else {
      comment.likes
          .add({'_id': currentUserId, "name": homeController.userData.name});
    }

    postComments[commentIndex] = comment;
    update();

    try {
      await PostServices.toggleLikeOnComment(commentId);
      log('Like toggled successfully');
    } catch (e, stackTrace) {
      log('Error: ${e.toString()} $stackTrace');

      // Revert the like toggle on error
      if (isAlreadyLiked) {
        comment.likes
            .add({'_id': currentUserId, "name": homeController.userData.name});
      } else {
        comment.likes.removeWhere((like) => like['_id'] == currentUserId);
      }

      postComments[commentIndex] = comment;
      update();
      _handleError('Failed to toggle like on the comment.');
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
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
}
