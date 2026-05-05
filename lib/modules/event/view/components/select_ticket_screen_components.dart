import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/controller/event_screen_controller.dart';

import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';
import 'package:my_ticket/modules/event/view/components/event_detail_screen_components.dart';
import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:ticket_widget_plus/source/ticket_widget.dart';

class SelectTicketScreenComponents {
  static Widget eventInfoCard(EventModel event) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Appcolor.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              event.image ?? "",
              width: 130,
              height: 135,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Appcolor.secondaryColor,
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/calendar_outline.svg",
                      height: 12,
                      width: 12,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        event.date ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/location.svg",
                      height: 12,
                      width: 12,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        event.location ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/time.svg",
                      height: 12,
                      width: 12,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        event.time ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                EventDetailScreenComponents.avatarStack(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget ticketCard({
    required TicketModel ticket,
    required int index,
    required dynamic controller,
  }) {
    EventScreenController controller = Get.find<EventScreenController>();
    return Obx(() {
      final currentTicket = controller.tickets[index];
      return Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ticket.backgroundColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ticket.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: ticket.titleColor,
                  ),
                ),
                Text(
                  ticket.price,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: ticket.priceColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              ticket.description,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Appcolor.secondaryColor),
            ),
            SizedBox(height: 6),
            Text(
              "Includes",
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: ticket.titleColor),
            ),
            SizedBox(height: 6),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: ticket.includes.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(Icons.circle, size: 6),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: Appcolor.secondaryColor),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(
                                  color: Appcolor.strokeColor,
                                  width: 0.5,
                                )),
                            child: GestureDetector(
                              onTap: () => controller.decrementTicket(index),
                              child: Icon(Icons.remove, size: 23),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            '${currentTicket.quantity}',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(width: 10),
                          Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(
                                  color: Appcolor.strokeColor,
                                  width: 0.5,
                                )),
                            child: GestureDetector(
                              onTap: () => controller.incrementTicket(index),
                              child: Icon(Icons.add, size: 23),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: ticket.titleColor, width: 1)),
                  child: Text(
                    '${currentTicket.quantity}',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Appcolor.secondaryColor),
                  ),
                )
              ],
            ),
          ],
        ),
      );
    });
  }

  static Widget totalTicket(
    BuildContext context,
  ) {
    ExperienceScreenController controller =
        Get.find<ExperienceScreenController>();

    return Obx(() {
      final uniqueTicketNames =
          controller.selectedTickets.map((t) => t.title).toSet();

      double ticketHeightFactor = uniqueTicketNames.length > 1 ? 0.37 : 0.28;

      return Ticket(
        backgroundColor: Appcolor.selectedBackground,
        ticketHeight: MediaQuery.of(context).size.height * ticketHeightFactor,
        numberOfSmallClips: 0,
        smallClipRadius: 0,
        circlePosition: 0.69,
        borderRadius: 15,
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (controller.selectedTickets.isEmpty)
              ticketAmount(
                'No ticket selected',
                '',
              )
            else
              ...controller.selectedTickets.map((t) => ticketAmount(
                    t.title,
                    '\$${(t.priceValue * t.quantity).toStringAsFixed(0)}',
                  )),
            ticketAmount(
                'Sub Total', '\$${controller.subTotal.toStringAsFixed(0)}'),
            ticketAmount('Ticket QTY', '${controller.totalQty}'),
            ticketAmount(
                'Service Fee',
                controller.servicefee == 0
                    ? '-'
                    : '\$${controller.servicefee.toInt()}'),
            ticketAmount('Tax',
                controller.tax == 0 ? '-' : '\$${controller.tax.toInt()}'),
            SizedBox(height: 20),
            ticketAmount(
                'Total', '\$${controller.grandtotal.toStringAsFixed(0)}',
                color: Appcolor.primaryColor),
          ],
        ),
      );
    });
  }

  static Widget ticketAmount(
    String label,
    String amount, {
    Color? color,
  }) {
    return Padding(
      padding: EdgeInsets.all(2.0),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color ?? Colors.grey),
          ),
          Spacer(),
          Text(
            amount,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: color ?? Appcolor.secondaryColor),
          ),
        ],
      ),
    );
  }
}
