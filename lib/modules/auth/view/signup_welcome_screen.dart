import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/controller/signup_welcome_screen_controller.dart';
import 'package:my_ticket/modules/auth/view/login_screen.dart';

class SignupAboardScreen extends StatelessWidget {
  const SignupAboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupWelcomeScreenController>(
        init: SignupWelcomeScreenController(),
        builder: (controller) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (didPop) return;
              controller.onBackPressed();
            },
            child: Appbackground(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: SvgPicture.asset("assets/images/Success.svg"),
                      ),
                      Text(
                        "Welcome Aboard!",
                        style: TextStyle(
                            color: Appcolor.secondaryColor,
                            fontSize: 24,
                            fontWeight: FontWeight.w900),
                      ),
                      Text(
                        "Account Created Successfully",
                        style: TextStyle(
                            color: Appcolor.primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w900),
                      ).marginOnly(top: 5),
                      Text(
                        "You're all set to explore and enjoy everything MyTicket has to offer.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor,
                        ),
                      ).marginSymmetric(vertical: 10, horizontal: 10),
                    ],
                  ),
                  Positioned(
                      bottom: 0,
                      left: -17,
                      child: Image.asset(
                        'assets/images/party_left.png',
                        width: 180,
                        height: 180,
                      )),
                  Positioned(
                      bottom: 0,
                      right: -17,
                      child: Image.asset(
                        'assets/images/party_right.png',
                        width: 180,
                        height: 180,
                      )),
                  Positioned(
                    bottom: 30,
                    left: 16,
                    right: 16,
                    child: AppButton.primarybUtton(
                      context,
                      foregroundColor: Appcolor.whiteColor,
                      backgroundColor: Appcolor.primaryColor,
                      title: "Login",
                      onTap: () {
                        Get.offAll(() => LoginScreen());
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
