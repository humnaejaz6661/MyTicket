import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/book_and_select_ticket/view/book_and_select_ticket_screen.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/core/Utils/book_ticket.dart/view/book_ticket_screen.dart';
import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';
import 'package:my_ticket/modules/experience/view/components/select_ticket_screen_components.dart';
import 'package:my_ticket/modules/experience/view/components/experiene_screen_components.dart';

class BookTicketScreenOne extends StatelessWidget {
  const BookTicketScreenOne({super.key, required this.experience});
  final ExperienceScreenModel experience;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExperienceScreenController>(
      builder: (controller) => Appbackground(
          showBackButton: true,
          title: "Book Ticket",
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BookTicketScreenOneComponents.eventInfoCard(experience),
                      SizedBox(height: 12),
                      Text(
                        "Select Ticket",
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w900),
                      ),
                      ListView.builder(
                        itemCount: controller.tickets.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final ticket = controller.tickets[index];
                          return BookTicketScreenOneComponents.ticketCard(
                              ticket: ticket,
                              index: index,
                              controller: controller);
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
                    ],
                  ),
                ),
                ListView.builder(
                    //   physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    physics: BouncingScrollPhysics(),
                    itemCount: controller.experience.length,
                    itemBuilder: (context, index) {
                      final ExperienceScreenModel experience =
                          controller.experience[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          top: index == 0 ? 16 : 0,
                          bottom: index == controller.experience.length - 1
                              ? 16
                              : 0,
                        ),
                        child: ExperieneScreenComponents.RecommendedEventCardd(
                            context: context,
                            experience: experience,
                            index: index),
                      );
                    }),
              ],
            ),
          )),
    );
  }
}
