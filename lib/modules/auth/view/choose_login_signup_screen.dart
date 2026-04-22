import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/view/login_screen.dart';
import 'package:my_ticket/modules/auth/view/signup_user_info_screen.dart';

class ChooseLoginSignup extends StatelessWidget {
  const ChooseLoginSignup({super.key});

  @override
  Widget build(BuildContext context) {
    return Appbackground(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              height: 30,
            ),
            SvgPicture.asset(
              'assets/images/myticket_logo.svg',
              height: 60,
            ).marginOnly(bottom: 20),
            SvgPicture.asset(
              'assets/images/mobile_login.svg',
              height: MediaQuery.of(context).size.height * .36,
            ).paddingOnly(bottom: 22, right: 22, left: 22),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                RichText(
                  textAlign: TextAlign.left,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                      color: Appcolor.secondaryColor,
                    ),
                    children: [
                      TextSpan(text: 'Where '),
                      TextSpan(
                        text: 'Moments\n',
                        style: TextStyle(color: Appcolor.primaryColor),
                      ),
                      TextSpan(
                        text: 'Become ',
                        style: TextStyle(color: Appcolor.primaryColor),
                      ),
                      TextSpan(text: 'Memories'),
                    ],
                  ),
                ),
                RichText(
                    textAlign: TextAlign.left,
                    text: TextSpan(
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor,
                        ),
                        children: [
                          TextSpan(
                              text:
                                  "Unlock unique experiences, curated events and memorable adventures with "),
                          TextSpan(
                              text: "MyTicket",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ])).marginOnly(left: 4, top: 15, bottom: 15),
                Align(
                  child: Text(
                    "Join now or log in to continue your journey.",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * .037,
            ),
            AppButton.primarybUtton(
              context,
              foregroundColor: Appcolor.whiteColor,
              backgroundColor: Appcolor.primaryColor,
              onTap: () {
                Get.to(() => SignupUserInfoScreen());
              },
              title: "Sign Up",
            ),
            SizedBox(
              height: 10,
            ),
            AppButton.primarybUtton(
              context,
              backgroundColor: Colors.transparent,
              foregroundColor: Appcolor.primaryColor,
              onTap: () {
                Get.to(() => LoginScreen());
              },
              title: "Login",
            ),
          ],
        ),
      ),
    );
  }
}
