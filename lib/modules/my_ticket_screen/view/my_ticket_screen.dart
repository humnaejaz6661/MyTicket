// my_ticket_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/my_ticket_screen/controller/my_Ticket_screen_controller.dart';
import 'package:my_ticket/modules/my_ticket_screen/view/components/my_ticket_screen_components.dart';

class MyTicketScreen extends StatelessWidget {
  const MyTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> labels = ["Upcoming", "Past"];

    return GetBuilder<MyTicketScreenController>(
      init: MyTicketScreenController(),
      builder: (controller) => Appbackground(
        showProfile: true,
        showSearchBar: true,
        showBottomBar: true,
        child: Column(
          children: [
            Obx(
              () => Container(
                decoration: BoxDecoration(
                  color: Appcolor.whiteColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: List.generate(labels.length, (index) {
                    final isSelected = controller.selectedIndex.value == index;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => controller.changeIndex(index),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 350),
                          padding: EdgeInsets.symmetric(vertical: 10),
                          curve: Curves.easeInOut,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Appcolor.primaryColor
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Center(
                            child: Text(
                              labels[index],
                              style: TextStyle(
                                color: isSelected
                                    ? Appcolor.whiteColor
                                    : Appcolor.secondaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: Obx(() {
                final isUpcoming = controller.selectedIndex.value == 0;
                final list =
                    isUpcoming ? controller.upcomingList : controller.pastList;

                if (list.isEmpty) {
                  return Center(
                    child: Text(
                      isUpcoming ? 'No Upcoming Events' : 'No Past Events',
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.only(bottom: 20),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return MyTicketScreenComponents.ticketCard(
                      ticket: list[index],
                      isPast: !isUpcoming,
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
