import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/Player/story_and_post/controller/post_creation_controller.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';

class PostCreationDialog extends StatefulWidget {
  const PostCreationDialog({super.key});

  @override
  State<PostCreationDialog> createState() => _PostCreationDialogState();
}

class _PostCreationDialogState extends State<PostCreationDialog> {
  final PostController controller = Get.find();

  @override
  initState() {
    super.initState();
    controller.remove();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: kWhiteColor,
      insetPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
      ),
      child: Container(
        width: getWidth(350),
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(24), vertical: getHeight(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 0, color: kGreyShade1Color),
            SizedBox(height: getHeight(12)),
            TextField(
              style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
              onChanged: (value) {
                controller.updateDescription(value);

                final RegExp hashtagRegExp = RegExp(r"#(\w+)");
                final Iterable<Match> matches = hashtagRegExp.allMatches(value);
                controller.updateTags(
                    matches.map((match) => match.group(0) ?? '').toList());
              },
              decoration: InputDecoration(
                hintText: "What's on your mind?",
                hintStyle: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 15.sp, color: kGreyShade2Color),
                border: InputBorder.none,
              ),
              maxLines: 3,
            ),
            SizedBox(height: getHeight(12)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => controller.pickImages(),
                  child: Container(
                    height: getHeight(34),
                    width: getWidth(140),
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
                        Text(
                          "Photo/Video",
                          style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 14.sp, color: kGreyShade3Color),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: getHeight(34),
                    width: getWidth(140),
                    decoration: BoxDecoration(
                      color: kWhiteShadeColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(kLiveIcon,
                            height: getHeight(12), width: getWidth(13)),
                        SizedBox(width: getWidth(10)),
                        Text(
                          "Live Video",
                          style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 14.sp, color: kGreyShade3Color),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(12)),
            Obx(() {
              if (controller.selectedImages.isEmpty) {
                return const SizedBox.shrink();
              } else {
                return SizedBox(
                  height: getHeight(100),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.selectedImages.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(right: getWidth(8)),
                        child: Stack(
                          children: [
                            Image.file(
                              File(controller.selectedImages[index].path),
                              height: getHeight(80),
                              width: getWidth(80),
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              top: 0,
                              right: 3,
                              child: GestureDetector(
                                onTap: () =>
                                    controller.selectedImages.removeAt(index),
                                child: Container(
                                  height: getHeight(18),
                                  width: getWidth(18),
                                  decoration: const BoxDecoration(
                                    color: kRedColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.close,
                                    size: 15.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              }
            }),
            SizedBox(height: getHeight(30)),
            Obx(() => controller.isLoading.value
                ? const Center(
                    child: CircularProgressIndicator(
                      color: kRedColor,
                    ),
                  )
                : CustomButton(
                    height: 36,
                    width: 299,
                    borderRadius: 7,
                    title: 'Post',
                    color: kRedColor,
                    onTap: () {
                      controller.addPost();
                    },
                  )),
          ],
        ),
      ),
    );
  }
}
