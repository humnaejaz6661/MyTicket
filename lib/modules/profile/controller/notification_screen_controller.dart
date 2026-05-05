import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

class NotificationScreenController extends GetxController {
  final RxList<Map<String, dynamic>> pushNotifications = [
    {
      'title': 'New Events',
      'subtitle': 'Get notified about new events in your area',
      'isEnabled': true,
    },
    {
      'title': 'Event Reminders',
      'subtitle': 'Receive reminders before your events',
      'isEnabled': true,
    },
    {
      'title': 'Promotions',
      'subtitle': 'Special offers and discounts',
      'isEnabled': false,
    },
  ].obs;

  final RxList<Map<String, dynamic>> emailNotifications = [
    {
      'title': 'Booking Confirmations',
      'subtitle': 'Receive emails for booking confirmations',
      'isEnabled': true,
    },
    {
      'title': 'Event Reminders',
      'subtitle': 'Receive email reminders before events',
      'isEnabled': true,
    },
    {
      'title': 'Newsletter',
      'subtitle': 'Weekly updates and featured events',
      'isEnabled': false,
    },
  ].obs;

  void togglePush(int index, bool val) {
    pushNotifications[index]['isEnabled'] = val;
    pushNotifications.refresh();
  }

  void toggleEmail(int index, bool val) {
    emailNotifications[index]['isEnabled'] = val;
    emailNotifications.refresh();
  }

  void savePreferences() {
    Get.snackbar(
      'Saved',
      'Preferences saved successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Appcolor.whiteColor,
    );
  }
}
