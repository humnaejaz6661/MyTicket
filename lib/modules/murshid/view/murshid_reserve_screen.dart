import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/core/Utils/book_ticket.dart/view/book_ticket_screen.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_reserve_screen_controller.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';
import 'package:my_ticket/modules/murshid/view/components/murshid_reserve_screen_components.dart';
import 'package:my_ticket/modules/murshid/view/components/tour_reserve_screen_components.dart';

class MurshidReserveScreen extends StatelessWidget {
  const MurshidReserveScreen(
      {super.key, required this.guide, required this.tour});
  final MurshidScreenModel tour;
  final MurshidScreenModel guide;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MurshidReserveScreenController>(
        init: MurshidReserveScreenController(),
        builder: (controller) => Appbackground(
              showBackButton: true,
              title: "Book Ticket",
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MurshidReserveScreenComponents.reserveInfoCard(
                            guide, context, tour),
                        Text(
                          "Tour Information",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: Appcolor.primaryColor,
                          ),
                        ).marginSymmetric(vertical: 10),
                        Text(
                          "Tour Type:",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Appcolor.secondaryColor,
                          ),
                        ),
                        MurshidReserveScreenComponents.dropDownList(controller),
                        Text(
                          "Duration:",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Appcolor.secondaryColor,
                          ),
                        ),
                        MurshidReserveScreenComponents.dropDownListDuration(
                            controller),
                        Text(
                          "Date ",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        GestureDetector(
                          onTap: () => controller.pickDate(context),
                          child: CustomTextField(
                            hintText: "Choose Date",
                            isFocused: controller.isDobFocused,
                            controller: controller.dobcontroller,
                            readOnly: true,
                            prefixIcon: null,
                            suffixIcon: 'assets/icons/calendar.svg',
                            onTap: () => controller.pickDate(context),
                            onSufixTap: () => controller.pickDate(context),
                          ).marginOnly(bottom: 10),
                        ),
                        Text(
                          "Pickup Time ",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        GestureDetector(
                          onTap: () => controller.pickTime(context),
                          child: CustomTextField(
                            hintText: "Choose Time",
                            isFocused: controller.isTimeFocused,
                            controller: controller.timecontroller,
                            readOnly: true,
                            prefixIcon: null,
                            suffixIcon: 'assets/icons/calendar.svg',
                            onTap: () => controller.pickTime(context),
                            onSufixTap: () => controller.pickTime(context),
                          ).marginOnly(bottom: 10),
                        ),
                        Text(
                          "Tour Language:",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Appcolor.secondaryColor,
                          ),
                        ).marginOnly(bottom: 3),
                        TourReserveScreenComponents.dropDownList(guide),
                        Text(
                          "No of Tourist:",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Appcolor.secondaryColor,
                          ),
                        ).marginOnly(top: 16, bottom: 3),
                        TourReserveScreenComponents.touristCounter(),
                        Text(
                          "Describe your booking:",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Appcolor.secondaryColor,
                          ),
                        ).marginOnly(bottom: 3, top: 16),
                        CustomTextField(
                          hintText: 'Tell us',
                          prefixIcon: null,
                          controller: controller.experienceController,
                          minLines: 2,
                          maxLines: 3,
                          isFocused: controller.isExperienceFocused,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please Enter ";
                            }
                            return null;
                          },
                        ),
                        Text(
                          "Order Summary:",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: Appcolor.secondaryColor,
                          ),
                        ).marginSymmetric(vertical: 10),
                        Column(
                          children: [
                            TourReserveScreenComponents.totalTicket(
                                context, tour),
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
                                          color: Colors.black),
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
                            AppButton.primarybUtton(context,
                                foregroundColor: Appcolor.whiteColor,
                                backgroundColor: Appcolor.primaryColor,
                                title: "Reserve", onTap: () {
                              Get.to(() => BookTicketScreen());
                            }),
                          ],
                        ),
                      ]),
                ),
              ),
            ));
  }
}
