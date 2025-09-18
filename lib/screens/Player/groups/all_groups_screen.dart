import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/custom_widgets/top_row.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/screens/Player/groups/controller/all_groups_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class AllGroupsScreen extends StatefulWidget {
  final bool isOwner;

  const AllGroupsScreen({super.key, this.isOwner = false});

  @override
  State<AllGroupsScreen> createState() => _AllGroupsScreenState();
}

class _AllGroupsScreenState extends State<AllGroupsScreen> {
  final AllGroupsController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.fetchGroups();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () {
          return controller.fetchGroups();
        },
        child: Column(
          children: [
            widget.isOwner
                ? buildTopRow(isOwner: true)
                : const SizedBox.shrink(),
            widget.isOwner
                ? SizedBox(height: getHeight(24))
                : SizedBox(height: getHeight(96)),
            _buildSearchBar(),
            // SizedBox(height: getHeight(17)),
            // _buildFilterTabs(),
            _buildGroupList(),
            SizedBox(height: getHeight(20)),
            widget.isOwner
                ? const SizedBox.shrink()
                : CustomButton(
                    borderRadius: 7,
                    title: '+ Create New Group',
                    height: 36,
                    width: 164,
                    color: kRedColor,
                    onTap: () {
                      Get.toNamed(kAddNewGroupScreenRoute);
                    },
                  ),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: CustomTextField(
        prefix: const Icon(
          Icons.search,
          color: kGreyColor,
        ),
        onChanged: controller.filterGroups,
        hintText: 'Search Chat',
        controller: TextEditingController(),
      ),
    );
  }

  // Widget _buildFilterTabs() {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       children: [
  //         _buildTab('All', () {
  //           controller.selectedTab.value = 'All';
  //           controller.filterGroups('');
  //         }),
  //         SizedBox(width: getHeight(12)),
  //         _buildTab('Unread', () {
  //           controller.selectedTab.value = 'Unread';
  //           controller.filterUnreadGroups();
  //         }),
  //         SizedBox(width: getHeight(12)),
  //         _buildTab('Groups', () {
  //           controller.selectedTab.value = 'Groups';
  //           controller.filterGroups('Groups');
  //         }),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildTab(String label, Function onTap) {
  //   return GestureDetector(
  //     onTap: () => onTap(),
  //     child: Obx(() => Container(
  //           padding: EdgeInsets.symmetric(
  //               horizontal: getWidth(9), vertical: getHeight(9)),
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(8),
  //             color: controller.selectedTab.value == label
  //                 ? kPrimaryColor
  //                 : kWhiteColor,
  //             border: Border.all(
  //               color: controller.selectedTab.value == label
  //                   ? kPrimaryColor
  //                   : kGreyColor,
  //             ),
  //           ),
  //           child: Text(
  //             label,
  //             style: AppStyles.greyTextStyle().copyWith(
  //               fontSize: 14.sp,
  //               color: controller.selectedTab.value == label
  //                   ? kWhiteColor
  //                   : kGreyColor,
  //             ),
  //           ),
  //         )),
  //   );
  // }

  Widget _buildGroupList() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Obx(() {
          if (controller.isLoading.value) {
            return ListView.builder(
              itemCount: 4,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: getWidth(7), vertical: getHeight(8)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                            backgroundColor: Colors.grey[300], radius: 25),
                        SizedBox(width: getWidth(8)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: getHeight(12),
                                width: getWidth(150),
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                ),
                              ),
                              SizedBox(height: getHeight(5)),
                              Container(
                                height: getHeight(20),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (controller.isError.value) {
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
                    onPressed: controller.fetchGroups,
                    icon: const Icon(Icons.replay_outlined),
                  ),
                ],
              ),
            );
          } else if (controller.filteredGroups.isEmpty) {
            return Center(
              child: Text(
                "No groups",
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            );
          }
          return ListView.builder(
            itemCount: controller.filteredGroups.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final group = controller.filteredGroups[index];
              return _buildGroupItem(group);
            },
          );
        }),
      ),
    );
  }

  Widget _buildGroupItem(Group group) {
    final lastMessage = group.chat.isNotEmpty ? group.chat[0] : null;

    final lastMessageDisplay = lastMessage == null
        ? 'No messages yet'
        : lastMessage.sender.id == controller.controller.userData.id
            ? 'You: ${lastMessage.message}'
            : lastMessage.message;

    final DateTime? messageTime =
        lastMessage?.timestamp;

    String formattedTime = '';

    if (messageTime != null) {
      if (DateFormat('yMd').format(messageTime) ==
          DateFormat('yMd').format(DateTime.now())) {
        formattedTime = DateFormat('h:mm a').format(messageTime);
      } else {
        formattedTime = DateFormat('E').format(messageTime);
      }
    }

    return Slidable(
      key: Key(group.name),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SizedBox(width: getWidth(10)),
          _buildSwipeAction(kMenuIcon, kBlackColor.withOpacity(0.04), () {}),
          _buildSwipeAction(kBellIcon, kBlackColor.withOpacity(0.04), () {}),
          _buildSwipeAction(kBinIcon, kRedColor, () {
            // controller.deleteGroup(group);
          }),
        ],
      ),
      child: InkWell(
        onTap: () {
          Get.toNamed(kGroupChatScreenRoute, arguments: group);
        },
        child: Container(
          height: getHeight(76),
          margin: EdgeInsets.only(bottom: getHeight(20)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: group.image == null || group.image == ""
                    ? AssetImage(kUserImg2) as ImageProvider
                    : NetworkImage(group.image!),
                radius: 25,
              ),
              SizedBox(width: getWidth(11)),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(group.name,
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 17.sp)),
                    Row(
                      children: [
                        Text(lastMessageDisplay,
                            style: AppStyles.greyTextStyle()
                                .copyWith(fontSize: 14.sp)),
                        SizedBox(width: getHeight(5)),
                        Text(formattedTime,
                            style: AppStyles.greyTextStyle()
                                .copyWith(fontSize: 14.sp)),
                      ],
                    ),
                  ],
                ),
              ),
              // group.groupMessages.any((msg) => !msg.isRead)
              //     ? Image.asset(
              //         kUnreadIcon,
              //         height: getHeight(16),
              //         width: getWidth(16),
              //       )
              //     : Image.asset(kReadIcon,
              //         height: getHeight(16), width: getWidth(16)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeAction(String icon, Color color, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(6)),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: getHeight(40),
          width: getWidth(40),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              icon,
              height: getHeight(19),
              width: getWidth(20),
            ),
          ),
        ),
      ),
    );
  }
}
