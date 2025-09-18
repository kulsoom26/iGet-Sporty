import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/models/message_model.dart';
import 'package:sporty_app/screens/Player/groups/controller/group_chat_controller.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:sporty_app/utils/app_colors.dart';

class GroupChatScreen extends StatefulWidget {
  const GroupChatScreen({super.key});

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  final GroupChatController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.fetchChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Group Chat'),
      body: Column(
        children: [
          _buildGroupInfo(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: kPrimaryColor,
                  ),
                );
              } else if (controller.isError.value) {
                return Center(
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
                        onPressed: controller.fetchChats,
                        icon: const Icon(Icons.replay_outlined),
                      ),
                    ],
                  ),
                );
              } else if (controller.messages.isEmpty) {
                return Center(
                  child: Text(
                    "No messages",
                    style: AppStyles.blackTextStyle()
                        .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return ListView.builder(
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  return _buildMessageBubble(controller.messages[index]);
                },
              );
            }),
          ),
          Obx(() => controller.isRecording.value
              ? _buildRecordingView()
              : _buildMessageInput()),
        ],
      ),
    );
  }

  Widget _buildGroupInfo() {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: getHeight(15), horizontal: getWidth(16)),
      child: InkWell(
        onTap: () {
          Get.toNamed(kGroupDetailScreenRoute);
        },
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage:
                  controller.group.image == null || controller.group.image == ""
                      ? AssetImage(kUserImg2) as ImageProvider
                      : NetworkImage(controller.group.image!),
              radius: 25,
            ),
            SizedBox(width: getWidth(11)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.group.name,
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 17.sp),
                ),
                Text(
                  "${controller.group.members.length} Players",
                  style: AppStyles.greyTextStyle().copyWith(
                      fontSize: 15.sp, color: kBlackColor.withOpacity(0.5)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(Message message) {
    bool isSentByUser =
        message.sender.id == controller.homeController.userData.id;
    return Align(
      alignment: isSentByUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
            vertical: getHeight(5), horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment:
              isSentByUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: getWidth(100),
                maxWidth: getWidth(280),
              ),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: kBlackColor.withOpacity(0.06),
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(18),
                    topRight: const Radius.circular(18),
                    bottomLeft: Radius.circular(isSentByUser ? 18 : 4),
                    bottomRight: Radius.circular(isSentByUser ? 0 : 18),
                  ),
                ),
                child:
                    // message.images != null && message.images!.isNotEmpty
                    //     ? GridView.builder(
                    //         shrinkWrap: true,
                    //         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    //             crossAxisCount: 2,
                    //             mainAxisSpacing: 4,
                    //             crossAxisSpacing: 4,
                    //             mainAxisExtent: getHeight(120)),
                    //         itemCount: message.images!.length,
                    //         itemBuilder: (context, index) {
                    //           return Image.file(
                    //             message.images![index],
                    //             fit: BoxFit.cover,
                    //             height: getHeight(120),
                    //             width: getWidth(100),
                    //           );
                    //         },
                    //       )
                    //     : message.audio != null
                    //         ? GestureDetector(
                    //             onTap: () =>
                    //                 controller.toggleAudioPlayback(message.audio!),
                    //             child: Obx(() {
                    //               return Row(
                    //                 mainAxisAlignment: MainAxisAlignment.end,
                    //                 children: [
                    //                   Padding(
                    //                     padding:
                    //                         EdgeInsets.only(bottom: getHeight(15)),
                    //                     child: Icon(
                    //                       controller.isPlayingAudio.value
                    //                           ? Icons.pause
                    //                           : Icons.play_arrow,
                    //                       size: 22.sp,
                    //                     ),
                    //                   ),
                    //                   SizedBox(width: getWidth(10)),
                    //                   Expanded(
                    //                     child: Column(
                    //                       crossAxisAlignment:
                    //                           CrossAxisAlignment.start,
                    //                       children: [
                    //                         Obx(() => Slider(
                    //                               value: controller
                    //                                   .audioSliderValue.value,
                    //                               onChanged: (value) {
                    //                                 controller.seekTo(value);
                    //                               },
                    //                               min: 0,
                    //                               max: controller
                    //                                   .audioSliderValue.value,
                    //                               activeColor: kPrimaryColor,
                    //                               inactiveColor: kGreyColor,
                    //                             )),
                    //                         Row(
                    //                           mainAxisAlignment:
                    //                               MainAxisAlignment.end,
                    //                           children: [
                    //                             Text(
                    //                               controller.audioPosition.value,
                    //                               style: AppStyles.greyTextStyle(),
                    //                             ),
                    //                           ],
                    //                         ),
                    //                       ],
                    //                     ),
                    //                   ),
                    //                 ],
                    //               );
                    //             }),
                    //           )
                    //         :
                    Text(
                  message.message,
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontSize: 17.sp, fontWeight: FontWeight.w400),
                ),
              ),
            ),
            SizedBox(height: getHeight(3)),
            Text(
              DateFormat('h:mm a').format(message.timestamp),
              style: AppStyles.greyTextStyle()
                  .copyWith(fontSize: 13.sp, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Obx(() {
          if (controller.selectedImages.isNotEmpty) {
            return Container(
              height: getHeight(90),
              margin: EdgeInsets.symmetric(vertical: getHeight(8)),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.selectedImages.length,
                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: getWidth(6)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.file(
                            controller.selectedImages[index],
                            width: getWidth(80),
                            height: getHeight(80),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: getHeight(2),
                        right: getWidth(9),
                        child: GestureDetector(
                          onTap: () => controller.removeImage(index),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: kRedColor,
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
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        }),
        Container(
          height: getHeight(85),
          color: kWhiteColor,
          padding: EdgeInsets.symmetric(horizontal: getWidth(8)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => controller.pickImageFromCamera(),
                    child: Image.asset(kCameraAddIcon,
                        height: getHeight(22),
                        width: getWidth(25),
                        color: kPrimaryColor),
                  ),
                  SizedBox(width: getWidth(12)),
                  GestureDetector(
                    onTap: () => controller.pickImagesFromGallery(),
                    child: Image.asset(kImgIcon,
                        height: getHeight(22),
                        width: getWidth(22),
                        color: kPrimaryColor),
                  ),
                  SizedBox(width: getWidth(12)),
                  GestureDetector(
                    onTap: () => controller.startRecording(),
                    child: Image.asset(kAudioIcon,
                        height: getHeight(24),
                        width: getWidth(18),
                        color: kPrimaryColor),
                  ),
                ],
              ),
              SizedBox(
                height: getHeight(40),
                width: getWidth(191),
                child: TextField(
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontSize: 17.sp, fontWeight: FontWeight.w400),
                  controller: controller.messageController,
                  decoration: InputDecoration(
                    fillColor: kBlackColor.withOpacity(0.05),
                    filled: true,
                    hintText: 'Type a message...',
                    hintStyle: AppStyles.greyTextStyle().copyWith(
                        fontSize: 15.5.sp, fontWeight: FontWeight.w400),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide:
                            const BorderSide(color: Colors.transparent)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide:
                            const BorderSide(color: Colors.transparent)),
                  ),
                ),
              ),
              Row(
                children: [
                  Image.asset(kLikeIcon,
                      height: getHeight(25),
                      width: getWidth(25),
                      color: kPrimaryColor),
                  SizedBox(width: getWidth(12)),
                  GestureDetector(
                    onTap: () => controller.sendMessage(),
                    child: Icon(
                      Icons.send,
                      color: kPrimaryColor,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecordingView() {
    return Container(
      height: getHeight(85),
      color: kWhiteColor,
      padding: EdgeInsets.symmetric(horizontal: getWidth(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.cancel, color: kRedColor),
            onPressed: () {
              controller.stopRecording();
              controller.isRecording.value = false;
            },
          ),
          Obx(() => Text(
                controller.recordingDuration.value,
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
              )),
          IconButton(
            icon: const Icon(Icons.send, color: kPrimaryColor),
            onPressed: () => controller.stopRecording(),
          ),
        ],
      ),
    );
  }
}
