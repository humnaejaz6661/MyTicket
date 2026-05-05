import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/book_ticket.dart/controller/book_ticket_screen_controller.dart';

import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/my_ticket_screen/view/my_ticket_screen.dart';

class BookTicketScreen extends StatelessWidget {
  BookTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookTicketScreenController>(
        init: BookTicketScreenController(),
        builder: (controller) => PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, result) {
                if (didPop) return;
                controller.onBackPressed();
              },
              child: Appbackground(
                showBackButton: true,
                title: "Book Title",
                child: Stack(
                  children: [
                    Column(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * .21,
                        ),
                        Center(
                          child: SvgPicture.asset("assets/images/Success.svg"),
                        ),
                        Text(
                          textAlign: TextAlign.center,
                          "Your request has been received!",
                          style: TextStyle(
                              color: Appcolor.secondaryColor,
                              fontSize: 22,
                              fontWeight: FontWeight.w900),
                        ),
                        Text(
                          "We will send your ticket and visa details to your email shortly.",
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
                        title: " My Tickets",
                        iconPath: "assets/images/fab_icon.png",
                        onTap: () {
                          Get.offAll(() => MyTicketScreen());
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ));
  }
}
