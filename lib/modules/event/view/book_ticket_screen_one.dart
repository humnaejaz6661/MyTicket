import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/controller/event_screen_controller.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/view/book_ticket_screen_two.dart';
import 'package:my_ticket/modules/event/view/components/book_ticket_screen_components.dart';
import 'package:my_ticket/modules/event/view/components/event_screen_components.dart';

class BookTicketScreen extends StatelessWidget {
  const BookTicketScreen({super.key, required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventScreenController>(
      builder: (controller) => Appbackground(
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
                Get.to(() => BookTicketScreenTwo(event: event));
              },
              title: "Continue",
            ),
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookTicketScreenComponents.eventInfoCard(event),
              SizedBox(height: 24),
              Text(
                "Ticket Information",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.secondaryColor,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Select Date:",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              GestureDetector(
                onTap: () => controller.pickDate(context),
                child: CustomTextField(
                  hintText: "Choose Date",
                  isFocused: controller.isdateFocused,
                  controller: controller.datecontroller,
                  readOnly: true,
                  prefixIcon: null,
                  suffixIcon: 'assets/icons/calendar.svg',
                  onTap: () => controller.pickDate(context),
                  onSufixTap: () => controller.pickDate(context),
                ).marginOnly(bottom: 10),
              ),
              Text(
                "Select Time:",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              GestureDetector(
                onTap: () => controller.pickDate(context),
                child: CustomTextField(
                  hintText: "Choose Time",
                  isFocused: controller.istimeFocused,
                  controller: controller.timecontroller,
                  readOnly: true,
                  prefixIcon: null,
                  suffixIcon: 'assets/icons/calendar.svg',
                  onTap: () => controller.pickDate(context),
                  onSufixTap: () => controller.pickDate(context),
                ).marginOnly(bottom: 10),
              ),
              Text(
                "Similar Experinece",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.secondaryColor,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: controller.event.length,
                  itemBuilder: (context, index) {
                    final EventModel events = controller.event[index];
                    return EventScreenComponents.RecommendedEventCardd(
                        context: context, event: events, index: index);
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
