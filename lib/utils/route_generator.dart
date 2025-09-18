import 'package:get/get.dart';
import 'package:sporty_app/screens/Player/booking_history/booking_history_screen.dart';
import 'package:sporty_app/screens/Player/chat/chat_screen.dart';
import 'package:sporty_app/screens/Player/community/community_bottom_bar_screen.dart';
import 'package:sporty_app/screens/Player/create_game/create_game_screen.dart';
import 'package:sporty_app/screens/Player/create_group/create_group_screen.dart';
import 'package:sporty_app/screens/Player/cricket/match_details_screen.dart';
import 'package:sporty_app/screens/Player/cricket/select_cricket_details_screen.dart';
import 'package:sporty_app/screens/Player/enable_location/enable_location_screen.dart';
import 'package:sporty_app/screens/Player/favorites/favorite_screen.dart';
import 'package:sporty_app/screens/Player/football/football_match_details_screen.dart';
import 'package:sporty_app/screens/Player/football/select_football_details_screen.dart';
import 'package:sporty_app/screens/Player/game_detail/all_players_screen.dart';
import 'package:sporty_app/screens/Player/game_detail/game_detail_screen.dart';
import 'package:sporty_app/screens/Player/groups/group_chat_screen.dart';
import 'package:sporty_app/screens/Player/groups/group_details_screen.dart';
import 'package:sporty_app/screens/Player/map/map_screen.dart';
import 'package:sporty_app/screens/Player/payment/add_card_screen.dart';
import 'package:sporty_app/screens/Player/payment/payment_screen.dart';
import 'package:sporty_app/screens/Player/player_bottom_bar/player_bottom_bar_screen.dart';
import 'package:sporty_app/screens/Player/player_notification/player_notification_screen.dart';
import 'package:sporty_app/screens/Player/player_profile/player_profile_screen.dart';
import 'package:sporty_app/screens/Player/post_detail/post_detail_screen.dart';
import 'package:sporty_app/screens/Player/ratings_and_review/ratings_and_review_screen.dart';
import 'package:sporty_app/screens/Player/story_and_post/add_story_screen.dart';
import 'package:sporty_app/screens/Player/story_and_post/view_story_screen.dart';
import 'package:sporty_app/screens/Player/update_location/update_location_screen.dart';
import 'package:sporty_app/screens/Player/venue_booking/venue_booking_screen.dart';
import 'package:sporty_app/screens/auth_screens/forgot_password_screen.dart';
import 'package:sporty_app/screens/auth_screens/login_screen.dart';
import 'package:sporty_app/screens/auth_screens/new_password_screen.dart';
import 'package:sporty_app/screens/auth_screens/phone_verification_screen.dart';
import 'package:sporty_app/screens/auth_screens/register_screen.dart';
import 'package:sporty_app/screens/starting_screens/on_boarding_screen.dart';
import 'package:sporty_app/screens/starting_screens/splash_screen.dart';
import 'package:sporty_app/screens/venue_owner/booking_offer/booking_offer_screen.dart';
import 'package:sporty_app/screens/venue_owner/profile/venue_owner_profile_screen.dart';
import 'package:sporty_app/screens/venue_owner/venue_owner_bottom_bar/venue_owner_bottom_bar_screen.dart';
import 'package:sporty_app/screens/venue_owner/venue_owner_notifications/venue_owner_notification_screen.dart';
import 'package:sporty_app/screens/venue_owner/venues/add_venue_screen.dart';
import 'package:sporty_app/screens/venue_owner/venues/edit_venue_screen.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/screen_bindings.dart';

class RouteGenerator {
  static List<GetPage> getPages() {
    return [
      GetPage(
          name: kSplashScreenRoute,
          page: () => const SplashScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kLoginScreenRoute,
          page: () => LoginScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kRegisterScreenRoute,
          page: () => RegisterScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPhoneVerificationScreenRoute,
          page: () => PhoneVerificationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kOnBoardingScreenRoute,
          page: () => OnboardingScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPlayerProfileScreenRoute,
          page: () => PlayerProfileScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kEnableLocationScreenRoute,
          page: () => EnableLocationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPlayerBottomBarScreenRoute,
          page: () => const PlayerBottomBarScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPlayerNotificationsScreenRoute,
          page: () => PlayerNotificationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kMapScreenRoute,
          page: () => MapScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kChangeLocationScreenRoute,
          page: () => const UpdateLocationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kFavoritesScreenRoute,
          page: () => FavoriteScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kBookingHistoryScreenRoute,
          page: () => BookingHistoryScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kVenueBookingDetailScreenRoute,
          page: () => VenueBookingScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kRatingsAndReviewsScreenRoute,
          page: () => RatingsAndReviewScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kCommunityBottomBarScreenRoute,
          page: () => const CommunityBottomBarScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kChatScreenScreenRoute,
          page: () => ChatScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPaymentDetailsScreenRoute,
          page: () => PaymentScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kAddNewGroupScreenRoute,
          page: () => CreateGroupScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kAddStoryScreenRoute,
          page: () => StoryCreationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kViewStoryScreenRoute,
          page: () => ViewStoryScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPostDetailScreenRoute,
          page: () => PostDetailScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kGroupChatScreenRoute,
          page: () => GroupChatScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kGroupDetailScreenRoute,
          page: () => GroupInfoScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kGameDetailScreenRoute,
          page: () => GameDetailScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kAllPlayersScreenRoute,
          page: () => AllPlayersScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kCreateGameScreenRoute,
          page: () => CreateGameScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kAddCardScreenRoute,
          page: () => AddCardScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kSelectCricketDetailsScreenRoute,
          page: () => SelectCricketDetailsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kMatchDetailsScreenRoute,
          page: () => MatchDetailsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kVenueOwnerProfileScreenRoute,
          page: () => VenueOwnerProfileScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kVenueOwnerBottomBarScreenRoute,
          page: () => const VenueOwnerBottomBarScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kAddVenueScreenRoute,
          page: () => AddVenueScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kEditVenueScreenRoute,
          page: () => EditVenueScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kVenueOwnerNotificationsScreenRoute,
          page: () => VenueOwnerNotificationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kSendBookingOfferScreenRoute,
          page: () => BookingOfferScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kSelectFootballDetailsScreenRoute,
          page: () => SelectFootballDetailsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kFootballMatchDetailsScreenRoute,
          page: () => FootballMatchDetailsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kForgotPasswordScreenRoute,
          page: () => ForgotPasswordScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kNewPasswordScreenRoute,
          page: () => NewPasswordScreen(),
          binding: ScreenBindings()),
    ];
  }
}
