import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/models/notification_model.dart';

class VenueOwnerNotifcationController extends GetxController {
  var notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();

    notifications.addAll([
      NotificationModel(
        title: 'Payment Confirm',
        content:
            'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae',
        time: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      NotificationModel(
        title: 'Booking Confirmed',
        content:
            'Lorem ipsum dolor sit amet consectetur. Ultrici es tincidunt eleifend vitae',
        time: DateTime.now().subtract(const Duration(minutes: 25)),
      ),
    ]);
  }

  String formatTimeAgo(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return DateFormat('d MMM y').format(time);
    }
  }

  bool isToday(DateTime date) {
    final now = DateTime.now();
    return now.day == date.day &&
        now.month == date.month &&
        now.year == date.year;
  }
}
