import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/profile/view/language_screen.dart';
import 'package:my_ticket/modules/profile/view/notification_screen.dart';
import 'package:my_ticket/modules/profile/view/personal_info_screen.dart';

class ProfileScreenComponents {
  static Widget profileSetting() {
    return Container(
      // margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
          // color: Appcolor.whiteColor,
          //borderRadius: BorderRadius.circular(16),

          ),
      child: Column(
        children: [
          menuItem(
            icon: Icons.person,
            title: 'Personal Information',
            onTap: () => Get.to(() => PersonalInfoScreen()),
          ),
          divider(),
          menuItem(
            icon: Icons.notifications,
            title: 'Notifications',
            onTap: () => Get.to(() => NotificationsScreen()),
          ),
          divider(),
          menuItem(
            icon: Icons.language,
            title: 'Language',
            onTap: () => Get.to(() => LanguageScreen()),
          ),
          divider(),
          menuItem(
            icon: Icons.description,
            title: 'Term of Services',
          ),
          divider(),
          menuItem(
            icon: Icons.privacy_tip,
            title: 'Privacy Policy',
          ),
          divider(),
          menuItem(
            icon: Icons.help,
            title: 'Help & Support',
          ),
          divider(),
          menuItem(
            icon: Icons.info,
            title: 'About App',
          ),
        ],
      ),
    );
  }

  static Widget menuItem({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        // padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Appcolor.primaryColor, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Appcolor.secondaryColor,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Appcolor.secondaryColor,
      ),
    );
  }

  static Widget divider() {
    return Divider(
      height: 1.5,
      indent: 16,
      endIndent: 16,
      color: Colors.grey[300],
    );
  }
}
