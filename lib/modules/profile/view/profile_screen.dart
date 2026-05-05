import 'package:flutter/material.dart';

import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/profile/view/components/profile_screen_components.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Appbackground(
      title: "MY Profile ",
      showBackButton: true,
      showBottomBar: true,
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
                      "Abdul Rehman",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Appcolor.secondaryColor,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Account Setting",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor,
                ),
              ),
              ProfileScreenComponents.profileSetting(),
              SizedBox(
                height: 30,
              ),
              AppButton.primarybUtton(context,
                  foregroundColor: Appcolor.whiteColor,
                  backgroundColor: Appcolor.primaryColor,
                  onTap: () {},
                  title: "Logout")
            ],
          ),
        ),
      ),
    );
  }
}
