import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/models/post_model.dart';
import 'package:sporty_app/screens/Player/community_home/controller/community_home_controller.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/screens/Player/story_and_post/post_creation_dialog.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:shimmer/shimmer.dart';

class CommunityHomeScreen extends StatefulWidget {
  const CommunityHomeScreen({super.key});

  @override
  State<CommunityHomeScreen> createState() => _CommunityHomeScreenState();
}

class _CommunityHomeScreenState extends State<CommunityHomeScreen> {
  final CommunityHomeController controller = Get.find();

  final PlayerHomeController homeController = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      await Future.wait([
        controller.fetchPosts(),
        controller.fetchStories(),
      ]);
    } catch (e) {
      // Handle any errors if needed
    } finally {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Community'),
      body: RefreshIndicator(
        onRefresh: () async {
          _fetchData();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildStorySection(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: getWidth(14)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: getHeight(22)),
                    _buildWhatsOnYourMindField(context),
                    SizedBox(height: getHeight(13)),
                    _buildCreateGroupRow(),
                    SizedBox(height: getHeight(8)),
                    _buildPostSection(),
                    SizedBox(height: getHeight(20)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStorySection() {
    return Obx(() {
      if (controller.isLoadingStory.value) {
        return _buildLoadingStoryShimmer();
      } else if (controller.isErrorStory.value) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                controller.errorMessage.value,
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: getHeight(10)),
              IconButton(
                onPressed: controller.fetchStories,
                icon: const Icon(Icons.replay_outlined),
              ),
            ],
          ),
        );
      } else {
        final groupedStories = controller
            .groupBy(
              controller.stories,
              (story) => story.userId,
            )
            .values
            .toList();

        return SizedBox(
          height: getHeight(96),
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
            scrollDirection: Axis.horizontal,
            itemCount: groupedStories.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: EdgeInsets.only(right: getWidth(14)),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Get.toNamed(kAddStoryScreenRoute);
                        },
                        child: Container(
                          height: getHeight(76),
                          width: getWidth(76),
                          decoration: const BoxDecoration(
                            color: kPrimaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                              child: Image.asset(
                            kAddIcon,
                            height: getHeight(38),
                            width: getWidth(38),
                          )),
                        ),
                      ),
                      SizedBox(height: getHeight(5)),
                      Text('Your Story',
                          style: AppStyles.blackTextStyle()
                              .copyWith(fontSize: 13.sp)),
                    ],
                  ),
                );
              } else {
                final userStories = groupedStories[index - 1];
                final firstStory = userStories.first;
                return Padding(
                  padding: EdgeInsets.only(right: getWidth(14)),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Get.toNamed(kViewStoryScreenRoute,
                              arguments: userStories);
                        },
                        child: Container(
                          height: getHeight(76),
                          width: getWidth(76),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: firstStory.isNewStory
                                    ? kPrimaryColor
                                    : kWhiteColor,
                                width: 3),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Container(
                              height: getHeight(61.38),
                              width: getWidth(61.38),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: firstStory.userImg.isEmpty
                                  ? Center(
                                      child: Text(
                                        firstStory.userName[0]
                                            .toUpperCase(), // First letter of the name
                                        style: const TextStyle(
                                          fontSize:
                                              24, // Adjust font size as needed
                                          fontWeight: FontWeight.bold,
                                          color: kGreyColor,
                                        ),
                                      ),
                                    )
                                  : ClipOval(
                                      child: Image.network(
                                        firstStory.userImg,
                                        fit: BoxFit.cover,
                                        width: getWidth(61.38),
                                        height: getHeight(61.38),
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          // Handle case where the network image fails
                                          return Center(
                                            child: Text(
                                              firstStory.userName[0]
                                                  .toUpperCase(),
                                              style: const TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                                color: kGreyColor,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: getHeight(5)),
                      Text(firstStory.userName,
                          style: AppStyles.blackTextStyle()
                              .copyWith(fontSize: 13.sp)),
                    ],
                  ),
                );
              }
            },
          ),
        );
      }
    });
  }

  Widget _buildLoadingStoryShimmer() {
    return SizedBox(
      height: getHeight(96),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              margin: EdgeInsets.only(right: getWidth(14)),
              height: getHeight(76),
              width: getWidth(76),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWhatsOnYourMindField(BuildContext context) {
    return InkWell(
      onTap: () {
        showDialog(
            context: context, builder: (context) => PostCreationDialog());
      },
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(24), vertical: getHeight(24)),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(24),
              bottomLeft: Radius.circular(24)),
          border: Border.all(color: kGreyShade1Color),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 0, color: kGreyShade1Color),
            SizedBox(height: getHeight(20)),
            Text("What's on your mind, Hasheem?",
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 15.sp, color: kGreyShade2Color)),
            SizedBox(height: getHeight(20)),
            Container(
              height: getHeight(34),
              width: getWidth(299),
              decoration: BoxDecoration(
                color: kWhiteShadeColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(kCameraAddIcon,
                      height: getHeight(12), width: getWidth(13)),
                  SizedBox(width: getWidth(10)),
                  Text("Photo/Video",
                      style: AppStyles.blackTextStyle()
                          .copyWith(fontSize: 14.sp, color: kGreyShade3Color)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateGroupRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => controller.toggleGroupView(),
          child: Obx(
            () => CircleAvatar(
              radius: 20,
              backgroundColor: kPrimaryColor,
              child: Center(
                  child: Image.asset(
                controller.isGroupViewActive.value
                    ? kCardViewIcon
                    : kListViewIcon,
                height: getHeight(24),
                width: getWidth(24),
              )),
            ),
          ),
        ),
        CustomButton(
          borderRadius: 7,
          title: '+ Create New Group',
          height: 36,
          width: 164,
          color: kRedColor,
          onTap: () {
            Get.toNamed(kAddNewGroupScreenRoute);
          },
        ),
        GestureDetector(
          child: CircleAvatar(
            radius: 20,
            backgroundColor: kPrimaryColor,
            child: Center(
                child: Image.asset(
              kFilterIcon,
              height: getHeight(24),
              width: getWidth(24),
            )),
          ),
        ),
      ],
    );
  }

  Widget _buildPostSection() {
    return Obx(() {
      if (controller.isLoading.value) {
        return _buildLoadingShimmer();
      } else if (controller.isError.value) {
        return Center(
          child: SizedBox(
            height: getHeight(300),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  controller.errorMessage.value,
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: getHeight(10)),
                IconButton(
                  onPressed: controller.fetchPosts,
                  icon: const Icon(Icons.replay_outlined),
                ),
              ],
            ),
          ),
        );
      } else {
        if (!controller.isGroupViewActive.value) {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: getWidth(30),
                mainAxisSpacing: getHeight(19),
                mainAxisExtent: getHeight(330)),
            itemCount: controller.posts.length,
            itemBuilder: (context, index) {
              final post = controller.posts[index];
              return _buildPostGridItem(post);
            },
          );
        } else {
          return Column(
            children: controller.posts.map((post) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: getHeight(10)),
                child: _buildPostListItem(post),
              );
            }).toList(),
          );
        }
      }
    });
  }

  Widget _buildLoadingShimmer() {
    return !controller.isGroupViewActive.value
        ? GridView.builder(
            itemCount: 4,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: getWidth(30),
                mainAxisSpacing: getHeight(19),
                mainAxisExtent: getHeight(330)),
            itemBuilder: (context, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[300],
                  ),
                ),
              );
            },
          )
        : ListView.builder(
            itemCount: 2,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: getHeight(150),
                  margin: EdgeInsets.only(bottom: getHeight(10)),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[300],
                  ),
                ),
              );
            },
          );
  }

  Widget _buildPostListItem(PostModel post) {
    return InkWell(
      onTap: () {
        Get.toNamed(kPostDetailScreenRoute, arguments: post.id);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: getWidth(14)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: kWhiteColor,
          border: Border.all(color: kGreyShade1Color),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPostHeader(post),
            SizedBox(height: getHeight(12)),
            _buildPostDescription(post),
            SizedBox(height: getHeight(16)),
            _buildPostImages(post),
            SizedBox(height: getHeight(18)),
            _buildPostFooter(post),
            SizedBox(height: getHeight(16)),
            if (controller.isGroupViewActive.value)
              //  _buildGroupViewContent(post),
              SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }

  Widget _buildPostGridItem(PostModel post) {
    return InkWell(
      onTap: () {
        Get.toNamed(kPostDetailScreenRoute, arguments: post.id);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: getWidth(5)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: kWhiteColor,
          border: Border.all(color: kGreyShade1Color),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPostHeader(post),
            SizedBox(height: getHeight(5)),
            _buildFirstPostImage(post),
            SizedBox(height: getHeight(10)),
            Text(
              post.postDescription!,
              maxLines: 2,
              style: AppStyles.blackTextStyle().copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(height: getHeight(8)),
            Text(
              "Posted ${controller.formatTimeAgo(post.createdAt)}",
              style: AppStyles.greyTextStyle()
                  .copyWith(fontSize: 13.sp, fontWeight: FontWeight.w400),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildPostHeader(PostModel post) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundImage: (post.user.profilePicture?.isNotEmpty ?? false)
            ? NetworkImage(post.user.profilePicture!)
            : AssetImage(kUserImg),
        radius: controller.isGroupViewActive.value ? 26 : 18,
      ),
      title: Text(
          (post.user.name?.isNotEmpty ?? false) ? post.user.name! : 'Unknown',
          style: AppStyles.blackTextStyle().copyWith(
              fontWeight: FontWeight.w600,
              fontSize: controller.isGroupViewActive.value ? 16.sp : 14.sp)),
      subtitle: controller.isGroupViewActive.value
          ? Text(
              controller.formatTimeAgo(post.createdAt),
              style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
            )
          : null,
    );
  }

  Widget _buildPostImages(PostModel post) {
    return SizedBox(
      height: getHeight(220),
      width: double.infinity,
      child: post.postImages.isEmpty
          ? Container(
              height: getHeight(200),
              width: getWidth(154),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.grey[300],
              ),
              child: const Icon(Icons.image, size: 50, color: Colors.grey),
            )
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: post.postImages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: getWidth(8)),
                  child: Hero(
                    tag: 'postImage_${post.id}_$index',
                    child: CachedNetworkImage(
                      imageUrl: post.postImages[index],
                      placeholder: (context, url) => _buildImagePlaceholder(),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                      imageBuilder: (context, imageProvider) => Container(
                        height: getHeight(220),
                        width: getWidth(100),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildFirstPostImage(PostModel post) {
    if (post.postImages.isEmpty) {
      return Container(
        height: getHeight(193),
        width: getWidth(154),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Colors.grey[300],
        ),
        child: const Icon(Icons.image, size: 50, color: Colors.grey),
      );
    }

    if (post.postImages.first == '') {
      return Container(
        height: getHeight(193),
        width: getWidth(154),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Colors.grey[300],
        ),
        child: const Icon(Icons.image, size: 50, color: Colors.grey),
      );
    }

    return Hero(
      tag: 'postImage_${post.id}_first',
      child: CachedNetworkImage(
        imageUrl: post.postImages.first,
        placeholder: (context, url) => _buildImagePlaceholder(),
        errorWidget: (context, url, error) => const Icon(Icons.error),
        imageBuilder: (context, imageProvider) => Container(
          height: getHeight(193),
          width: getWidth(154),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: getHeight(193),
        width: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.grey[300],
        ),
      ),
    );
  }

  Widget _buildPostDescription(PostModel post) {
    return Text(post.postDescription!,
        maxLines: 4,
        style: AppStyles.blackTextStyle().copyWith(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          overflow: TextOverflow.ellipsis,
        ));
  }

  Widget _buildPostFooter(PostModel post) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(15)),
              child: Text(
                '${post.likes.length}',
                style: AppStyles.greyTextStyle().copyWith(fontSize: 13.sp),
              ),
            ),
            SizedBox(height: getHeight(8)),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    controller.toggleLike(post);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    height: getHeight(40),
                    width: getWidth(40),
                    decoration: BoxDecoration(
                      color: post.likes.contains(homeController.userData.id)
                          ? kPrimaryColor
                          : kPrimaryColor.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        kLikeIcon,
                        height: getHeight(18),
                        width: getWidth(18),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: getWidth(14)),
                Container(
                  height: getHeight(40),
                  width: getWidth(40),
                  decoration: BoxDecoration(
                    color: kBlueColor.withOpacity(0.28),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      kCommentIcon,
                      height: getHeight(18),
                      width: getWidth(18),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // Widget _buildGroupViewContent(PostModel post) {
  //   return Container(
  //     height: getHeight(77),
  //     width: getWidth(372),
  //     padding: EdgeInsets.only(top: getHeight(14)),
  //     decoration: const BoxDecoration(
  //         border: Border(top: BorderSide(color: kGreyShade1Color))),
  //     //child:
  //     //  post.postComments.isEmpty
  //     //     ? const Center(
  //     //         child: Text('No comments'),
  //     //       )
  //     //     : _buildComment(post.postComments[0]),
  //   );
  // }

  // Widget _buildComment(CommentModel comment) {
  //   return Row(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       CircleAvatar(
  //         backgroundImage: AssetImage(comment.id),
  //         radius: 18,
  //       ),
  //       SizedBox(width: getWidth(8)),
  //       Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text(comment.id,
  //               style: AppStyles.blackTextStyle()
  //                   .copyWith(fontWeight: FontWeight.w700)),
  //           SizedBox(height: getHeight(5)),
  //           Text(comment.description,
  //               style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp)),
  //           SizedBox(height: getHeight(6)),
  //           Row(
  //             children: [
  //               Text('Like',
  //                   style: AppStyles.greyTextStyle().copyWith(
  //                       fontSize: 13.sp, fontWeight: FontWeight.w700)),
  //               SizedBox(width: getWidth(18)),
  //               Text('Reply',
  //                   style: AppStyles.greyTextStyle().copyWith(
  //                       fontSize: 13.sp, fontWeight: FontWeight.w700)),
  //               SizedBox(width: getWidth(28)),
  //               Text(controller.formatTimeAgo(comment.createdAt),
  //                   style: AppStyles.greyTextStyle().copyWith(fontSize: 13.sp)),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ],
  //   );
  // }
}
