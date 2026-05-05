import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';

import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/controller/event_screen_controller.dart';

import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/core/Utils/book_ticket.dart/view/book_ticket_screen.dart';
import 'package:my_ticket/modules/event/view/components/select_ticket_screen_components.dart';
import 'package:my_ticket/modules/experience/view/components/select_ticket_screen_components.dart';

class SelectTicketScreen extends StatelessWidget {
  const SelectTicketScreen({super.key, required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventScreenController>(
      builder: (controller) => Appbackground(
          showBackButton: true,
          title: "Book Ticket",
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SelectTicketScreenComponents.eventInfoCard(event),
                  Text(
                    "Select Ticket",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                  ListView.builder(
                    itemCount: controller.tickets.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final ticket = controller.tickets[index];
                      return BookTicketScreenOneComponents.ticketCard(
                          ticket: ticket, index: index, controller: controller);
                    },
                  ),
                  Obx(() {
                    if (controller.totalQty <= 0) {
                      return SizedBox.shrink();
                    }
                    return Column(
                      children: [
                        Text(
                          "Order Summary",
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: Appcolor.secondaryColor),
                        ).marginOnly(top: 5, bottom: 10),
                        BookTicketScreenOneComponents.totalTicket(
                          context,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Transform.scale(
                              scale: 1.2,
                              child: Obx(() => Checkbox(
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.padded,
                                    value: controller.isChecked.value,
                                    activeColor: Appcolor.primaryColor,
                                    side: BorderSide(
                                      color: Appcolor.strokeColor,
                                      width: 1,
                                    ),
                                    onChanged: (bool? value) {
                                      if (value != null) {
                                        controller.toggleCheckbox(value);
                                      }
                                    },
                                  )),
                            ),
                            SizedBox(
                              width: 280,
                              child: RichText(
                                text: TextSpan(
                                  text: "By proceeding, you agree to our ",
                                  style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Appcolor.secondaryColor),
                                  children: [
                                    TextSpan(
                                      text: 'Terms of Service ',
                                      style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Appcolor.primaryColor),
                                    ),
                                    TextSpan(text: " and"),
                                    TextSpan(
                                      text: ' Privacy Policy',
                                      style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Appcolor.primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ).marginOnly(top: 10, bottom: 10),
                        AppButton.primarybUtton(
                          context,
                          foregroundColor: Appcolor.whiteColor,
                          backgroundColor: Appcolor.primaryColor,
                          title: "Book Ticket",
                          onTap: () {
                            Get.to(() => BookTicketScreen());
                          },
                        ),
                      ],
                    );
                  }),

                  // ListView.builder(
                  //   itemCount: controller.tickets.length,
                  //   shrinkWrap: true,
                  //   physics: NeverScrollableScrollPhysics(),
                  //   itemBuilder: (context, index) {
                  //     final ticket = controller.tickets[index];
                  //     return BookTicketScreenOneComponents.ticketCard(
                  //         ticket: ticket, index: index);
                  //   },
                  // ),
                ],
              ),
            ),
          )),
    );
  }
}
