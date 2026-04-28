import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/view/book_ticket_screen_three.dart';
import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';
import 'package:my_ticket/modules/experience/view/components/book_ticket_screen_one_components.dart';

class BookTicketScreenOne extends StatelessWidget {
  const BookTicketScreenOne({super.key, required this.experience});
  final ExperienceScreenModel experience;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExperienceScreenController>(
      builder: (controller) => Appbackground(
          showBackButton: true,
          title: "Book Ticket",
          bottomBar: Padding(
            padding: EdgeInsets.all(16.0),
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
                  BookTicketScreenOneComponents.eventInfoCard(experience),
                  SizedBox(height: 12),
                  Text(
                    "Select Ticket",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                  ListView.builder(
                    itemCount: controller.tickets.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final ticket = controller.tickets[index];
                      return BookTicketScreenOneComponents.ticketCard(
                          ticket: ticket, index: index);
                    },
                  )
                ],
              ),
            ),
          )),
    );
  }
}
