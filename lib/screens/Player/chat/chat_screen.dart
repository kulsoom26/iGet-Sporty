import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/models/booking_model.dart';
import 'package:sporty_app/models/message_model.dart';
import 'package:sporty_app/screens/Player/chat/controller/chat_controller.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/utils/app_colors.dart';

class ChatScreen extends StatelessWidget {
  final BookingModel booking = Get.arguments['booking'] as BookingModel;
  final bool isOwner = Get.arguments['isOwner'];

  final ChatController controller = Get.find();

  ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leadingWidth: getWidth(40),
        titleSpacing: getWidth(13),
        title: Row(
          children: [
            CircleAvatar(backgroundImage: booking.userImg == '' ? AssetImage(kUserImg1): NetworkImage(booking.userImg)),
            SizedBox(width: getWidth(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.userName,
                  style: AppStyles.whiteTextStyle().copyWith(fontSize: 16.sp),
                ),
                Text(
                  'Active Now',
                  style: AppStyles.whiteTextStyle().copyWith(
                      fontSize: 14.sp, color: kWhiteColor.withOpacity(0.5)),
                ),
              ],
            ),
          ],
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(10)),
          child: InkWell(
              onTap: () {
                Get.back();
              },
              child: const Icon(
                Icons.arrow_back,
                color: kWhiteColor,
              )),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: getWidth(14)),
            child: Image.asset(
              kCallIcon,
              color: kWhiteColor,
              height: getHeight(24),
              width: getWidth(24),
            ),
          )
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [
                  SizedBox(height: getHeight(15)),
                  _buildBookingInfo(),
                  _buildMessagesList(),
                  _buildBookingOffer(booking),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Obx(() => controller.isRecording.value
                ? _buildRecordingView()
                : _buildMessageInput()),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingInfo() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: Container(
        height: getHeight(254),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: kGreyShade1Color),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: booking.userImg == ''
                      ? Image.asset(
                          kUserImg,
                          height: getHeight(45),
                          width: getWidth(45),
                          fit: BoxFit.cover,
                        )
                      : Image.network(
                          booking.userImg,
                          height: getHeight(45),
                          width: getWidth(45),
                          fit: BoxFit.cover,
                          
                        ),
                ),
                SizedBox(width: getWidth(18)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.userName,
                      style: AppStyles.blackTextStyle()
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Spacer(),
                Container(
                  width: getWidth(92),
                  height:getHeight(22),
                  decoration: BoxDecoration(
                    color: kGreyShade9Color,
                    borderRadius: BorderRadius.circular(6)
                  ),
                  child: Center(
                    child: Text('Pending', style: AppStyles.blackTextStyle(),),
                  ),
                )
              ],
            ),
            SizedBox(height: getHeight(15)),
            Text(
              'Sports:',
              style: AppStyles.blackTextStyle().copyWith(fontSize: 14.sp),
            ),
            SizedBox(height: getHeight(4)),
            _buildAvailableSports(),
            SizedBox(height: getHeight(12)),
            Text(
              'Date:',
              style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
            ),
            SizedBox(height: getHeight(4)),
            Text(
              ' ${booking.date}',
              style: AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: getHeight(15)),
            Text(
              'Time Slot:',
              style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
            ),
            SizedBox(height: getHeight(4)),
            Text(
              ' ${booking.timeSlot}',
              style: AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessagesList() {
    return Obx(() => ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.messages.length,
          itemBuilder: (context, index) {
            MessageModel message = controller.messages[index];

            if (message.isOffer && message.bookingOffer != null) {
              return _buildBookingOffer(message.bookingOffer!);
            } else {
              return _buildMessageBubble(message);
            }
          },
        ));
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
                  InkWell(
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

  Widget _buildMessageBubble(MessageModel message) {
    bool isSentByUser = message.sender == 'user';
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
                child: message.images != null && message.images!.isNotEmpty
                    ? GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 4,
                            crossAxisSpacing: 4,
                            mainAxisExtent: getHeight(120)),
                        itemCount: message.images!.length,
                        itemBuilder: (context, index) {
                          return Image.file(
                            message.images![index],
                            fit: BoxFit.cover,
                            height: getHeight(120),
                            width: getWidth(100),
                          );
                        },
                      )
                    : message.audio != null
                        ? GestureDetector(
                            onTap: () =>
                                controller.toggleAudioPlayback(message.audio!),
                            child: Obx(() {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Padding(
                                    padding:
                                        EdgeInsets.only(bottom: getHeight(15)),
                                    child: Icon(
                                      controller.isPlayingAudio.value
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      size: 22.sp,
                                    ),
                                  ),
                                  SizedBox(width: getWidth(10)),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Obx(() => Slider(
                                              value: controller
                                                  .audioSliderValue.value,
                                              onChanged: (value) {
                                                controller.seekTo(value);
                                              },
                                              min: 0,
                                              max: controller
                                                  .audioSliderValue.value,
                                              activeColor: kPrimaryColor,
                                              inactiveColor: kGreyColor,
                                            )),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Text(
                                              controller.audioPosition.value,
                                              style: AppStyles.greyTextStyle(),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }),
                          )
                        : Text(
                            message.message,
                            style: AppStyles.blackTextStyle().copyWith(
                                fontSize: 17.sp, fontWeight: FontWeight.w400),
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

  Widget _buildBookingOffer(BookingModel booking) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(16), vertical: getHeight(10)),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: kGreyShade1Color),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Venue Booking Offer',
                style: AppStyles.blackTextStyle()
                    .copyWith(fontWeight: FontWeight.w600, fontSize: 15.sp),
              ),
            ),
            SizedBox(height: getHeight(20)),
            Text(
              'Total Amount = ${booking.totalAmount} Pkr',
              style: AppStyles.greyTextStyle()
                  .copyWith(fontWeight: FontWeight.w400, fontSize: 14.sp),
            ),
            SizedBox(height: getHeight(12)),
            CustomButton(
              height: 56,
              width: 330,
              title: isOwner ? 'Edit' : 'Checkout',
              color: kPrimaryColor,
              onTap: () {
                if (!isOwner) {
                  Get.toNamed(kPaymentDetailsScreenRoute);
                } else {
                  Get.toNamed(kSendBookingOfferScreenRoute, arguments: booking);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableSports() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: booking.sports
          .map(
            (sport) => Padding(
                padding: EdgeInsets.only(right: getWidth(15)),
                child: Container(
                  width: getWidth(40),
                  height: getHeight(40),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Colors.white,
                      border: Border.all(
                        color: kGreyShade1Color,
                      )),
                  child: Center(
                    child: Image.asset(
                      sport.icon,
                      height: getHeight(20),
                      width: getWidth(20),
                      color: kGreyColor,
                    ),
                  ),
                )),
          )
          .toList(),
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
