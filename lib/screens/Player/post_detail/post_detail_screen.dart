import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/models/post_model.dart';
import 'package:sporty_app/screens/Player/post_detail/controller/post_detail_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final PostDetailController controller = Get.find();
  final FocusNode _commentFocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.id = Get.arguments as String;
    controller.getSpecificPost();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar(title: 'Post'),
        body: Obx(
          () => controller.isLoading.value
              ? Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Column(
                    children: [
                      Container(
                        height: getHeight(436),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                        ),
                      ),
                      SizedBox(height: getHeight(12)),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(7), vertical: getHeight(4)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                                backgroundColor: Colors.grey[300], radius: 25),
                            SizedBox(height: getHeight(8)),
                            Container(
                              height: getHeight(10),
                              width: getWidth(150),
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                              ),
                            ),
                            SizedBox(height: getHeight(12)),
                            Container(
                              height: getHeight(30),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              : controller.isError.value
                  ? Center(
                      child: SizedBox(
                        height: getHeight(300),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              controller.errorMessage.value,
                              style: AppStyles.blackTextStyle().copyWith(
                                  fontSize: 16.sp, fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: getHeight(10)),
                            IconButton(
                              onPressed: controller.getSpecificPost,
                              icon: const Icon(Icons.replay_outlined),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Obx(() {
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildPostImage(controller.post.value),
                            _buildPostDetails(controller.post.value),
                            SizedBox(height: getHeight(15)),
                            _buildCommentsSection(controller.post.value),
                            SizedBox(height: getHeight(26)),
                            _buildAddCommentSection(),
                            SizedBox(height: getHeight(26)),
                          ],
                        ),
                      );
                    }),
        ));
  }

  Widget _buildPostImage(PostModel post) {
    return post.postImages.isEmpty
        ? Container(
            height: getHeight(436),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[300],
            ),
            child: const Icon(Icons.image, size: 50, color: Colors.grey),
          )
        : Column(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: getHeight(436),
                  enableInfiniteScroll: false,
                  viewportFraction: 1.0,
                  enlargeCenterPage: true,
                  scrollDirection: Axis.horizontal,
                  onPageChanged: (index, reason) {
                    controller.currentImageIndex.value = index;
                  },
                ),
                items: post.postImages.map((imagePath) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Hero(
                        tag: 'postImage_${post.id}_first',
                        child: CachedNetworkImage(
                          imageUrl: post.postImages.first,
                          placeholder: (context, url) =>
                              _buildImagePlaceholder(),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                          imageBuilder: (context, imageProvider) => Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: getHeight(8)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  post.postImages.length,
                  (index) => Obx(() => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: controller.currentImageIndex.value == index
                            ? getWidth(8)
                            : getWidth(6),
                        height: controller.currentImageIndex.value == index
                            ? getWidth(8)
                            : getWidth(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: controller.currentImageIndex.value == index
                              ? kPrimaryColor
                              : kGreyColor,
                        ),
                      )),
                ),
              ),
            ],
          );
  }

  Widget _buildImagePlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 220,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[300],
        ),
      ),
    );
  }

  Widget _buildPostDetails(PostModel post) {
    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: getWidth(7), vertical: getHeight(4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundImage: (post.user.profilePicture?.isNotEmpty ?? false)
                  ? NetworkImage(post.user.profilePicture!)
                  : AssetImage(kUserImg),
              radius: 25),
          SizedBox(height: getHeight(8)),
          Text(
              (post.user.name?.isNotEmpty ?? false)
                  ? post.user.name!
                  : 'Unknown',
              style: AppStyles.blackTextStyle()
                  .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: getHeight(12)),
          RichText(
            text: TextSpan(
                text: post.postDescription,
                style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
                children: [
                  TextSpan(
                    text: (post.hashtags?.isNotEmpty ?? false)
                        ? "   ${post.hashtags!.join(' ')}"
                        : "",
                    style: AppStyles.blackTextStyle()
                        .copyWith(fontSize: 14.sp, color: kRedColor),
                  ),
                ]),
          ),
          SizedBox(height: getHeight(12)),
          Text('Posted ${controller.formatTimeAgo(post.createdAt)}',
              style: AppStyles.greyTextStyle().copyWith(fontSize: 13.sp)),
        ],
      ),
    );
  }

  Widget _buildCommentsSection(PostModel post) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
      child: controller.postComments.isEmpty
          ? const Center(
              child: Text('No comments'),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var comment in controller.postComments)
                  _buildCommentItem(comment)
              ],
            ),
    );
  }

  Widget _buildCommentItem(CommentModel comment) {
    final likeText = comment.likes
            .any((like) => like['_id'] == controller.homeController.userData.id)
        ? 'Liked'
        : 'Like';
    return Padding(
      padding: EdgeInsets.symmetric(vertical: getHeight(8)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundImage: (comment.user.profilePicture == null ||
                      comment.user.profilePicture!.isEmpty)
                  ? AssetImage(kUserImg)
                  : NetworkImage(comment.user.profilePicture!) as ImageProvider,
              radius: 18),
          SizedBox(width: getWidth(8)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                      text: comment.user.name != ""
                          ? comment.user.name
                          : 'Unknown',
                      style: AppStyles.blackTextStyle().copyWith(
                          fontSize: 14.sp, fontWeight: FontWeight.w700),
                      children: [
                        TextSpan(
                            text: "      ${comment.description}",
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontSize: 14.sp)),
                      ]),
                ),
                SizedBox(height: getHeight(2)),
                Row(
                  children: [
                    SizedBox(width: getWidth(8)),
                    GestureDetector(
                      onTap: () {
                        controller.setReplyingTo(comment.id);
                        _commentFocusNode.requestFocus();
                      },
                      child: Text(
                        'Answer',
                        style:
                            AppStyles.greyTextStyle().copyWith(fontSize: 13.sp),
                      ),
                    ),
                    SizedBox(width: getWidth(16)),
                    InkWell(
                      onTap: () {
                        controller.toggleLikeOnComment(comment.id);
                      },
                      child: Text(
                        likeText,
                        style: AppStyles.greyTextStyle().copyWith(
                            fontSize: 13.sp,
                            color: comment.likes.any((like) =>
                                    like['_id'] ==
                                    controller.homeController.userData.id)
                                ? kPrimaryColor
                                : kGreyColor),
                      ),
                    ),
                    SizedBox(width: getWidth(5)),
                    comment.likes.isEmpty
                        ? const SizedBox()
                        : Text(
                            "${comment.likes.length}",
                            style: AppStyles.greyTextStyle().copyWith(
                                fontSize: 13.sp, color: kGreyShadeColor),
                          ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddCommentSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(7)),
      child: CustomTextField(
        height: getHeight(58),
        focusNode: _commentFocusNode,
        maxLines: 2,
        controller: controller.commentController,
        hintText: 'Leave a comment',
        suffixText: GestureDetector(
          onTap: () {
            controller.addComment();
          },
          child: Obx(
            () => Text('Publish',
                style: AppStyles.primaryTextStyle().copyWith(
                  fontSize: 14.sp,
                  color: controller.isLoadingComment.value
                      ? kGreyColor
                      : kPrimaryColor,
                  fontWeight: FontWeight.w400,
                )),
          ),
        ),
      ),
    );
  }
}
