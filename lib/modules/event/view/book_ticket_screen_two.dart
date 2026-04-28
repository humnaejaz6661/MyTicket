import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/view/book_ticket_screen_three.dart';
import 'package:my_ticket/modules/event/view/components/book_ticket_screen_two_components.dart';

class BookTicketScreenTwo extends StatelessWidget {
  const BookTicketScreenTwo({super.key, required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return Appbackground(
        showBackButton: true,
        title: "Book Ticket",
        bottomBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: AppButton.primarybUtton(
              context,
              foregroundColor: Appcolor.whiteColor,
              backgroundColor: Appcolor.primaryColor,
              onTap: () {
                Get.to(() => BookTicketScreenThree());
              },
              title: "Continue",
            ),
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BookTicketScreenTwoComponents.eventInfoCard(event),
                SizedBox(height: 24),
              ],
            ),
          ),
        ));
  }
}
