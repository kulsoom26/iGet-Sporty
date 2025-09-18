import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/screens/Player/groups/controller/group_chat_controller.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class GroupInfoScreen extends StatelessWidget {
  final GroupChatController controller = Get.find();

  GroupInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: ''),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: getHeight(20)),
        child: Column(
          children: [
            SizedBox(height: getHeight(15)),
            CircleAvatar(
              backgroundImage: AssetImage(kUserImg2),
              radius: 40,
            ),
            SizedBox(height: getHeight(24)),
            Text(
              controller.group.name,
              style: AppStyles.blackTextStyle().copyWith(fontSize: 17.sp),
            ),
            SizedBox(height: getHeight(6)),
            Text(
              "This group was created by ${controller.group.name}",
              style: AppStyles.greyTextStyle(),
            ),
            SizedBox(height: getHeight(6)),
            Text(
              "Total Members : ${controller.group.members.length}",
              style: AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: getHeight(97)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildActionItem(
                  icon: kExitIcon,
                  label: 'Exit Group',
                  onTap: () {
                    //controller.exitGroup();
                  },
                ),
                SizedBox(width: getWidth(42)),
                _buildActionItem(
                  icon: kWarningIcon,
                  label: 'Report Group',
                  onTap: () {
                    //  controller.reportGroup();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Image.asset(icon, height: getHeight(24), width: getWidth(24)),
          SizedBox(width: getWidth(4)),
          Text(
            label,
            style: AppStyles.greyTextStyle(),
          ),
        ],
      ),
    );
  }
}
