import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/book_ticket.dart/view/book_ticket_screen.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';
import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:my_ticket/modules/experience/view/components/select_ticket_screen_components.dart';
import 'package:ticket_widget_plus/source/ticket_widget.dart';

class BookAndSelectTicket<T extends GetxController> extends StatelessWidget {
  final T controller;

  const BookAndSelectTicket({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller as dynamic;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select Ticket",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
        ),
        ListView.builder(
          itemCount: ctrl.tickets.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final ticket = ctrl.tickets[index];
            return BookTicketScreenOneComponents.ticketCard(
                ticket: ticket, index: index, controller: controller);
          },
        ),
        Obx(() {
          if (ctrl.totalQty <= 0) {
            return const SizedBox.shrink();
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
              // BookTicketScreenOneComponents.totalTicket(context),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Transform.scale(
                    scale: 1.2,
                    child: Obx(() => Checkbox(
                          materialTapTargetSize: MaterialTapTargetSize.padded,
                          value: ctrl.isChecked.value,
                          activeColor: Appcolor.primaryColor,
                          side: BorderSide(
                            color: Appcolor.strokeColor,
                            width: 1,
                          ),
                          onChanged: (bool? value) {
                            if (value != null) {
                              ctrl.toggleCheckbox(value);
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
                  //   Get.to(() => BookTicketScreen());
                },
              ),
            ],
          );
        }),
      ],
    );
  }
}
