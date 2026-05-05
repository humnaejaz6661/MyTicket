import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/profile/controller/personal_info_screen_controller.dart';

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PersonalInfoScreenController>(
      init: PersonalInfoScreenController(),
      builder: (controller) => Appbackground(
        showBackButton: true,
        title: "Personal Information",
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage:
                            AssetImage('assets/images/review_profile.png'),
                      ),
                      Text(
                        "Tap to change profile picture",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor,
                        ),
                      ).marginOnly(top: 10)
                    ],
                  ),
                ),
                Text(
                  "Full Name:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Appcolor.secondaryColor,
                  ),
                ).marginOnly(top: 10),
                CustomTextField(
                  hintText: "Name",
                  prefixIcon: null,
                  isFocused: controller.isNameFocused,
                  controller: controller.nameController,
                ),
                Text(
                  "Email Address:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Appcolor.secondaryColor,
                  ),
                ).marginOnly(top: 10),
                CustomTextField(
                  hintText: "Email",
                  prefixIcon: null,
                  isFocused: controller.isEmailFocused,
                  controller: controller.emailController,
                ),
                Text(
                  "Phone Number:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Appcolor.secondaryColor,
                  ),
                ).marginOnly(top: 10),
                CustomTextField(
                  hintText: "Phone Number",
                  prefixIcon: null,
                  isFocused: controller.isPhoneNoFocused,
                  controller: controller.phoneNoController,
                ),
                SizedBox(
                  height: 20,
                ),
                AppButton.primarybUtton(context,
                    backgroundColor: Appcolor.whiteColor,
                    foregroundColor: Appcolor.primaryColor,
                    borderColor: Appcolor.primaryColor,
                    onTap: () {},
                    title: "Change Password"),
                SizedBox(
                  height: 10,
                ),
                AppButton.primarybUtton(context,
                    backgroundColor: Appcolor.whiteColor,
                    foregroundColor: Appcolor.primaryColor,
                    borderColor: Appcolor.primaryColor,
                    onTap: () {},
                    title: "Delete Account"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
