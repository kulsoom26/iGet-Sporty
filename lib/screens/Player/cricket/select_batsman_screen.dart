import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/cricket_player_model.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

import 'controller/cricket_controller.dart';

class SelectBatsmanScreen extends StatelessWidget {
  final CricketController controller = Get.find();
  final bool isPlaying;
  final String? dismissalReason;

  SelectBatsmanScreen(
      {super.key, this.isPlaying = false, this.dismissalReason});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Select Batsmen'),
      body: Column(
        children: [
          Obx(() {
            final batsmenList = isPlaying
                ? controller.getPlayersForCurrentTeam()
                : controller.getBatsmenForSelectedTeam();
            return Expanded(
              child: batsmenList.isEmpty
                  ? const Center(
                      child: Text('No Batsman'),
                    )
                  : GridView.builder(
                      padding: EdgeInsets.symmetric(
                          vertical: getHeight(24), horizontal: 0),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: getWidth(0),
                          mainAxisSpacing: getHeight(16),
                          mainAxisExtent: getHeight(105)),
                      itemCount: batsmenList.length,
                      itemBuilder: (context, index) {
                        final player = batsmenList[index];
                        return InkWell(
                          onTap: () {
                            if (isPlaying) {
                              controller.replaceOutPlayer(
                                  player, dismissalReason!);
                              Get.back();
                            }
                          },
                          child: Column(
                            children: [
                              player.playerImage == null
                                  ? Image.asset(
                                      kTeamImg,
                                      height: getHeight(76),
                                      width: getWidth(89),
                                      fit: BoxFit.cover,
                                    )
                                  : Image.file(
                                      File(
                                        player.playerImage!.path,
                                      ),
                                      height: getHeight(76),
                                      width: getWidth(89),
                                      fit: BoxFit.cover,
                                    ),
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.only(top: getHeight(3)),
                                decoration: const BoxDecoration(
                                    border: Border(
                                        top: BorderSide(
                                            color: kGreyShade1Color))),
                                child: Text(
                                  player.playerName,
                                  style: AppStyles.blackTextStyle().copyWith(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            );
          }),
          SizedBox(height: getHeight(20)),
          CustomButton(
            height: 36,
            width: 192,
            color: kRedColor,
            borderRadius: 7,
            title: 'Add / Create Player',
            onTap: () {
              _showAddPlayerDialog(context, 'Batsman');
            },
          ),
          SizedBox(height: getHeight(35)),
        ],
      ),
    );
  }

  void _showAddPlayerDialog(BuildContext context, String playerType) {
    String playerName = '';
    String playerId = '';
    final Rxn<XFile> selectedImage = Rxn<XFile>();

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: getWidth(302),
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(16), vertical: getHeight(21)),
            decoration: BoxDecoration(
                color: kWhiteColor, borderRadius: BorderRadius.circular(30)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      height: getHeight(16),
                      width: getWidth(16),
                      decoration: const BoxDecoration(
                          color: kBlackTextColor, shape: BoxShape.circle),
                      child: Icon(
                        Icons.close,
                        color: kWhiteColor,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: getHeight(8)),
                Center(
                    child:
                        Text('Add Player', style: AppStyles.blackTextStyle())),
                SizedBox(height: getHeight(15)),
                GestureDetector(
                  onTap: () async {
                    final ImagePicker picker = ImagePicker();
                    selectedImage.value =
                        await picker.pickImage(source: ImageSource.gallery);
                  },
                  child: Center(
                    child: Obx(() {
                      return CircleAvatar(
                        backgroundColor: kWhiteColor,
                        radius: 30,
                        backgroundImage: selectedImage.value == null
                            ? AssetImage(kTeam) as ImageProvider
                            : FileImage(File(selectedImage.value!.path)),
                      );
                    }),
                  ),
                ),
                SizedBox(height: getHeight(7)),
                Center(
                  child: Text('Change Photo',
                      style:
                          AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
                ),
                SizedBox(height: getHeight(15)),
                Text('Player Name',
                    style:
                        AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
                TextField(
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
                  decoration: InputDecoration(
                    hintText: 'Enter Player Name',
                    hintStyle:
                        AppStyles.greyTextStyle().copyWith(fontSize: 13.sp),
                    border: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                    enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                    focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                  ),
                  onChanged: (value) {
                    playerName = value;
                  },
                ),
                SizedBox(height: getHeight(8)),
                Center(
                  child: Text('OR',
                      style:
                          AppStyles.greyTextStyle().copyWith(fontSize: 12.sp)),
                ),
                SizedBox(height: getHeight(8)),
                Text('Player ID',
                    style:
                        AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
                TextField(
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
                  decoration: InputDecoration(
                    hintText: 'Enter Player ID',
                    hintStyle:
                        AppStyles.greyTextStyle().copyWith(fontSize: 13.sp),
                    border: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                    enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                    focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                  ),
                  onChanged: (value) {
                    playerId = value;
                  },
                ),
                SizedBox(height: getHeight(35)),
                Center(
                  child: CustomButton(
                    height: 36,
                    width: 164,
                    color: kRedColor,
                    borderRadius: 7,
                    title: 'Create',
                    onTap: () {
                      if (playerName.isNotEmpty && playerId.isNotEmpty) {
                        final newPlayer = CricketPlayerModel(
                          playerName: playerName,
                          playerId: playerId,
                          playerType: playerType,
                          playerImage: selectedImage.value,
                        );
                        controller.addPlayerToTeam(newPlayer);
                        Get.back();
                      } else {
                        showCustomSnackbar(
                            'Error', 'Please fill all the fields');
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
