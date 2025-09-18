import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/custom_widgets/filter_dialog.dart';
import 'package:sporty_app/custom_widgets/player_detail_dialog.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/screens/Player/my_sporties/controller/sporties_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class MySportiesScreen extends StatelessWidget {
  final SportiesController controller = Get.find();

  MySportiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(96)),
              _buildSearchBar(),
              SizedBox(height: getHeight(16)),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => _showFilterDialog(context),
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
                  SizedBox(width: getWidth(10)),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: _buildAppliedFilters(),
                    ),
                  )
                ],
              ),
              SizedBox(height: getHeight(16)),
              Text('Recent Matches',
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp)),
              _buildGroupList(controller.filteredGroups, context, true),
              SizedBox(height: getHeight(16)),
              Text('Active Sporties',
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp)),
              _buildGroupList(controller.filteredGroups, context, false),
              SizedBox(height: getHeight(16)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGroupList(
      RxList<GroupModel> groups, BuildContext context, bool isRecent) {
    return Obx(() {
      return ListView.builder(
        shrinkWrap: true,
        itemCount: groups.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          GroupModel group = groups[index];
          return Padding(
            padding: EdgeInsets.only(bottom: getHeight(20)),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundImage: AssetImage(group.groupImg),
                radius: 25,
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  isRecent
                      ? Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: EdgeInsets.only(right: getWidth(80)),
                            child: GestureDetector(
                              onTap: () =>
                                  showOwnerDialog(context, group.owner!, index),
                              child: Image.asset(
                                kViewIcon,
                                height: getHeight(17),
                                width: getWidth(17),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                  Text(group.groupName,
                      style:
                          AppStyles.blackTextStyle().copyWith(fontSize: 17.sp)),
                ],
              ),
              trailing: isRecent
                  ? Image.asset(
                      kAddMemberIcon,
                      height: getHeight(24),
                      width: getWidth(24),
                    )
                  : GestureDetector(
                      onTap: () =>
                          showOwnerDialog(context, group.owner!, index),
                      child: Image.asset(
                        kViewIcon,
                        height: getHeight(17),
                        width: getWidth(17),
                      ),
                    ),
            ),
          );
        },
      );
    });
  }

  Widget _buildSearchBar() {
    return CustomTextField(
      prefix: const Icon(
        Icons.search,
        color: kGreyColor,
      ),
      hintText: 'Search mySporties',
      controller: controller.searchController,
      onChanged: (query) {
        controller.updateSearchQuery(query);
      },
    );
  }

  Widget _buildAppliedFilters() {
    return Obx(() {
      return Wrap(
        spacing: getWidth(10),
        children: controller.appliedFilters.map((filter) {
          return Container(
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(20), vertical: getHeight(14)),
            decoration: BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.circular(48),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  filter,
                  style: AppStyles.whiteTextStyle(),
                ),
                SizedBox(width: getWidth(10)),
                GestureDetector(
                  onTap: () {
                    controller.removeFilter(filter);
                  },
                  child: CircleAvatar(
                    radius: 6,
                    backgroundColor: kWhiteColor,
                    child: Center(
                      child: Icon(
                        Icons.clear,
                        color: kPrimaryColor,
                        size: 13.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      );
    });
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FilterDialog();
      },
    );
  }

  void showOwnerDialog(BuildContext context, OwnerModel owner, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PlayerDetailDialog(
          owner: owner,
          index: index,
        );
      },
    );
  }
}
