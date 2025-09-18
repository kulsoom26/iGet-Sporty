import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/models/game_model.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class GameCard extends StatelessWidget {
  final GameModel game;
  final String? tabValue;
  const GameCard({
    super.key,
    required this.game,
    this.tabValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: getWidth(339),
      padding: EdgeInsets.symmetric(
        horizontal: getWidth(12),
        vertical: getHeight(12),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: (game.booking.venue.venueImage == null ||
                        game.booking.venue.venueImage!.isEmpty)
                    ? Image.asset(
                        kVenueImg,
                        height: getHeight(63),
                        width: getWidth(62),
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        game.booking.venue.venueImage![0],
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.error);
                        },
                        height: getHeight(63),
                        width: getWidth(62),
                        fit: BoxFit.cover,
                      ),
              ),
              SizedBox(width: getWidth(11)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.gameName,
                    style: AppStyles.blackTextStyle(),
                  ),
                  SizedBox(height: getHeight(4)),
                  Row(
                    children: [
                      Text(
                        "by ${game.booking.venue.user?.name ?? 'Unknown'}",
                        style: AppStyles.greyTextStyle(),
                      ),
                      SizedBox(width: getWidth(4)),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Container(
                width: getWidth(41),
                height: getHeight(38),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  border: Border.all(color: kGreyShade1Color),
                ),
                child: Center(
                  child: Text(
                    "${game.team1.length}/${game.team2.length}",
                    style: AppStyles.blackTextStyle(),
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: getHeight(5)),
          // Text(
          //   "${venue.venueDistance} km away",
          //   style: AppStyles.greyTextStyle()
          //       .copyWith(fontSize: 13.sp, color: kGreyShadeColor),
          // ),
          SizedBox(height: getHeight(12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${formatDateTime(DateTime.parse(game.booking.bookingDate))}/ ${game.booking.bookingTimeFrom}",
                    style: AppStyles.blackTextStyle(),
                  ),
                  SizedBox(height: getHeight(2)),
                  Row(
                    children: [
                      Image.asset(
                        kLocationIc,
                        height: getHeight(15),
                        width: getWidth(15),
                        color: kGreyColor,
                      ),
                      SizedBox(width: getWidth(4)),
                      Text(
                        game.booking.venue.venueLocation!,
                        style: AppStyles.greyTextStyle(),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Rs. ${game.booking.venue.pricePerHour}",
                    style: AppStyles.blackTextStyle(),
                  ),
                  SizedBox(height: getHeight(2)),
                  Text(
                    "Per Hour",
                    style: AppStyles.greyTextStyle(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  String formatDateTime(DateTime dateTime) {
    final DateFormat dateFormatter = DateFormat('d MMM y');

    return '${dateFormatter.format(dateTime)} ';
  }
}
