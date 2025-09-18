import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/custom_widgets/game_card.dart';
import 'package:sporty_app/custom_widgets/top_row.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class PlayerHomeScreen extends StatefulWidget {
  const PlayerHomeScreen({super.key});

  @override
  State<PlayerHomeScreen> createState() => _PlayerHomeScreenState();
}

class _PlayerHomeScreenState extends State<PlayerHomeScreen> {
  final PlayerHomeController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getAllGames();
  }

  @override
  Widget build(BuildContext context) {
    controller.startBannerAutoSlide();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTopRow(),
            SizedBox(height: getHeight(32)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Obx(
                () => controller.isLoaded.value
                    ? Text(
                        'Good Afternoon,\n${controller.userData.name}!👋',
                        style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 20.sp, fontWeight: FontWeight.w500),
                      )
                    : const CircularProgressIndicator(),
              ),
            ),
            SizedBox(height: getHeight(28)),
            _buildSearchBar(),
            SizedBox(height: getHeight(20)),
            Obx(() => controller.isLoaded.value
                ? _buildBannerSlider()
                : const CircularProgressIndicator()),
            SizedBox(height: getHeight(18)),
            _buildSportsCategories(),
            SizedBox(height: getHeight(14)),
            _buildNearYouSection(),
            SizedBox(height: getHeight(18)),
            _buildCreateGameButton(),
            SizedBox(height: getHeight(18)),
            _buildCommunitySection(),
            SizedBox(height: getHeight(30)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: CustomTextField(
        controller: TextEditingController(),
        hintText: 'Search Venue',
        textInputType: TextInputType.text,
        prefix: const Icon(Icons.search, color: kGreyColor),
        onChanged: (value) => controller.updateSearchQuery(value),
      ),
    );
  }

  Widget _buildBannerSlider() {
    return Obx(
      () => SizedBox(
        height: getHeight(190),
        child: PageView.builder(
          controller: controller.bannerPageController,
          itemCount: controller.banners.length,
          itemBuilder: (context, index) {
            return Image.asset(
              controller.banners[index],
              height: getHeight(190),
              width: double.infinity,
            );
          },
        ),
      ),
    );
  }

  Widget _buildSportsCategories() {
    return SizedBox(
      height: getHeight(43),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(16), vertical: getHeight(4)),
        scrollDirection: Axis.horizontal,
        itemCount: sportsList.length,
        itemBuilder: (context, index) {
          final sport = sportsList[index];

          return GestureDetector(
            onTap: () {
              controller.selectSport(index);
              controller.filterVenues();
            },
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: getWidth(4)),
                child: Obx(() {
                  final isSelected = controller.selectedSport.value == index;
                  return Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: getWidth(9), vertical: getHeight(8)),
                    decoration: BoxDecoration(
                        color: isSelected ? kPrimaryColor : kWhiteColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color:
                                isSelected ? kPrimaryColor : kGreyShade1Color)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          sport.icon,
                          height: getHeight(15),
                          width: getWidth(15),
                          color: isSelected ? kWhiteColor : kGreyColor,
                        ),
                        SizedBox(width: getWidth(6)),
                        Text(
                          sport.name,
                          style: AppStyles.whiteTextStyle().copyWith(
                            color: isSelected ? kWhiteColor : kGreyColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                })),
          );
        },
      ),
    );
  }

  Widget _buildNearYouSection() {
    return Padding(
      padding: EdgeInsets.only(left: getWidth(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Near you",
            style: AppStyles.blackTextStyle().copyWith(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: getHeight(18)),
          Obx(() {
            if (controller.isLoading.value) {
              return const Center(
                  child: CircularProgressIndicator(
                color: kPrimaryColor,
              ));
            }
            if (controller.filteredGames.isEmpty) {
              return Center(
                child: Text(
                  "No nearby games for this sport",
                  style: AppStyles.greyTextStyle().copyWith(fontSize: 15.sp),
                ),
              );
            }

            return SizedBox(
              height: getHeight(180),
              child: ListView.builder(
                padding: EdgeInsets.symmetric(vertical: getHeight(8)),
                scrollDirection: Axis.horizontal,
                itemCount: controller.filteredGames.length,
                itemBuilder: (context, index) {
                  var game = controller.filteredGames[index];
                  return Padding(
                    padding: EdgeInsets.only(right: getWidth(20)),
                    child: GameCard(game: game),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCreateGameButton() {
    return Center(
      child: CustomButton(
        title: "+ Create Game",
        onTap: () {
          Get.toNamed(kCreateGameScreenRoute);
        },
        color: kRedColor,
        height: 36,
        width: 128,
        borderRadius: 7,
      ),
    );
  }

  Widget _buildCommunitySection() {
    return InkWell(
      onTap: () {
        Get.toNamed(kCommunityBottomBarScreenRoute);
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        margin: EdgeInsets.symmetric(horizontal: getWidth(16)),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: kWhiteColor,
            border: Border.all(color: kGreyShade1Color)),
        child: Row(
          children: [
            Container(
                width: getWidth(41),
                height: getHeight(38),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    border: Border.all(color: kGreyShade1Color)),
                child: Center(
                    child: Image.asset(
                  kCommunityIcon,
                  height: getHeight(32),
                  width: getWidth(32),
                ))),
            SizedBox(width: getWidth(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Community",
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
                ),
                Text(
                  "Unite with Passionate Players",
                  style: AppStyles.greyTextStyle(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
