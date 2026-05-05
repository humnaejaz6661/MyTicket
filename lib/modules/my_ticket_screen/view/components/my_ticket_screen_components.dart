import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/my_ticket_screen/model/ticket_model.dart';
import 'package:my_ticket/modules/my_ticket_screen/view/my_ticket_screen_detail.dart';

class MyTicketScreenComponents {
  static Color badgeColor(String? badge, bool isPast) {
    if (isPast) return Colors.grey[300]!;
    if (badge == 'VIP') return Color(0xffFFFBE5);
    return Color(0xFFFFEEE9);
  }

  static Color badgeTextColor(String? badge, bool isPast) {
    if (isPast) return Colors.grey;
    if (badge == 'VIP') return Color(0xFFD6B500);
    return Appcolor.primaryColor;
  }

  static Widget infoRow(IconData icon, String? text, bool isPast) {
    return Row(
      children: [
        Icon(
          icon,
          size: 13,
          color: isPast ? Colors.grey : Appcolor.primaryColor,
        ),
        SizedBox(width: 4),
        Text(
          text ?? '',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: isPast ? Colors.grey : Appcolor.secondaryColor,
          ),
        ),
      ],
    );
  }

  static Widget ticketCard({
    required TicketModel ticket,
    bool isPast = false,
  }) {
    return GestureDetector(
      onTap: () {
        Get.to(() => MyTicketScreenDetail(ticket: ticket));
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Appcolor.black.withOpacity(0.07),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                child: Image.asset(
                  ticket.image ?? '',
                  width: 100,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                      decoration: BoxDecoration(
                        color: badgeColor(ticket.badge, isPast),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        ticket.badge ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: badgeTextColor(ticket.badge, isPast),
                        ),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      ticket.title ?? '',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: isPast ? Colors.grey : Appcolor.secondaryColor,
                      ),
                    ),
                    SizedBox(height: 6),
                    infoRow(
                      Icons.calendar_month_outlined,
                      ticket.date,
                      isPast,
                    ),
                    SizedBox(height: 3),
                    infoRow(
                      Icons.access_time,
                      ticket.time,
                      isPast,
                    ),
                    SizedBox(height: 3),
                    infoRow(
                      Icons.location_on_outlined,
                      ticket.location,
                      isPast,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
