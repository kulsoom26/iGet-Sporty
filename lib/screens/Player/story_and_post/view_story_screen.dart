import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/models/post_model.dart';
import 'package:sporty_app/utils/app_colors.dart';

class ViewStoryScreen extends StatefulWidget {
  const ViewStoryScreen({super.key});

  @override
  State<ViewStoryScreen> createState() => _ViewStoryScreenState();
}

class _ViewStoryScreenState extends State<ViewStoryScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<StoryModel> userStories;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    userStories = Get.arguments as List<StoryModel>;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _showNextStory();
        }
      });

    _controller.forward();
  }

  void _showNextStory() {
    if (currentIndex < userStories.length - 1) {
      setState(() {
        currentIndex++;
      });
      _controller.reset();
      _controller.forward();
    } else {
      Get.back(); // Exit story view
    }
  }

  void _showPreviousStory() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentStory = userStories[currentIndex];

    return Scaffold(
      appBar: customAppBar(title: ''),
      body: GestureDetector(
        onTapDown: (details) {
          // Detect tap position to move to previous or next story
          final screenWidth = MediaQuery.of(context).size.width;
          if (details.globalPosition.dx < screenWidth / 2) {
            _showPreviousStory();
          } else {
            _showNextStory();
          }
        },
        child: Stack(
          children: [
            CachedNetworkImage(
              imageUrl: currentStory.imagePath!,
              placeholder: (context, url) => _buildImagePlaceholder(),
              errorWidget: (context, url, error) =>
                  const Center(child: Icon(Icons.error)),
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 5,
              right: 5,
              child: Column(
                children: [
                  // Progress bar for each story
                  Row(
                    children: userStories.map((story) {
                      int index = userStories.indexOf(story);
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                          child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, child) {
                                return LinearProgressIndicator(
                                  value: currentIndex > index
                                      ? 1.0
                                      : currentIndex == index
                                          ? _controller.value
                                          : 0.0,
                                  backgroundColor: Colors.grey.withOpacity(0.4),
                                  borderRadius: BorderRadius.circular(10),
                                  color: kPrimaryColor,
                                );
                              }),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[300],
        ),
      ),
    );
  }
}
