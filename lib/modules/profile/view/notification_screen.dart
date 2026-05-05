import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/profile/controller/notification_screen_controller.dart';
import 'package:my_ticket/modules/profile/view/components/notification_screen_components.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationScreenController>(
      init: NotificationScreenController(),
      builder: (controller) => Appbackground(
        title: 'Notifications',
        showBackButton: true,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text(
                "Push Notification",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor,
                ),
              ),
              SizedBox(height: 10),
              Obx(() => NotificationScreenComponents.buildList(
                    list: controller.pushNotifications,
                    onToggle: (index, val) => controller.togglePush(index, val),
                  )),
              SizedBox(height: 24),
              Text(
                "Email Notifications",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor,
                ),
              ),
              SizedBox(height: 10),
              Obx(() => NotificationScreenComponents.buildList(
                    list: controller.emailNotifications,
                    onToggle: (index, val) =>
                        controller.toggleEmail(index, val),
                  )),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.all(16),
                child: AppButton.primarybUtton(context,
                    backgroundColor: Appcolor.primaryColor,
                    foregroundColor: Appcolor.whiteColor,
                    onTap: () {},
                    title: "Save Preferences"),
              ),
              SizedBox(height: 30)
            ],
          ),
        ),
      ),
    );
  }
}
