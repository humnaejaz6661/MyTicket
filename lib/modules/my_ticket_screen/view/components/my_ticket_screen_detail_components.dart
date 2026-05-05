import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/my_ticket_screen/model/ticket_model.dart';

class MyTicketScreenDetailComponents {
  static Widget QR({
    required TicketModel ticket,
  }) {
    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Appcolor.secondaryColor.withOpacity(0.04),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 16, top: 10, bottom: 10),
            decoration: BoxDecoration(
              color: Appcolor.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticket.title ?? '',
                  style: TextStyle(
                    color: Appcolor.whiteColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  '${ticket.badge ?? ''} Ticket',
                  style: TextStyle(
                      color: Appcolor.whiteColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 16, top: 10, bottom: 16, right: 16),
            decoration: BoxDecoration(
              color: Appcolor.whiteColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Column(
              children: [
                infoRow(Icons.calendar_month_outlined, ticket.date ?? ''),
                SizedBox(height: 4),
                infoRow(Icons.access_time, ticket.time ?? ''),
                SizedBox(height: 4),
                infoRow(Icons.location_on_outlined, ticket.location ?? ''),
                SizedBox(height: 10),
                Text(
                  'Scan this QR code at the event',
                  style: TextStyle(
                      fontSize: 12,
                      color: Appcolor.primaryColor,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 16),
                SvgPicture.asset(
                  'assets/images/qr_code.svg',
                  width: 150,
                  height: 150,
                ),
                SizedBox(height: 12),
                Text(
                  ticket.ticketId ?? '',
                  style: TextStyle(
                    fontSize: 13,
                    color: Appcolor.secondaryColor,
                    letterSpacing: 1,
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.only(top: 16, left: 16, bottom: 10, right: 16),
                  margin: EdgeInsets.only(top: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Appcolor.selectedBackground,
                  ),
                  child: Column(
                    children: [
                      orderInfo("Order ID", ticket.orderId ?? ""),
                      orderInfo("Purchase Date", ticket.purchaseDate ?? ""),
                      orderInfo("Total Seats", "01"),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                              "Price",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Appcolor.primaryColor,
                              ),
                            ),
                            Spacer(),
                            Text(
                              ticket.price ?? "",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Appcolor.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget infoRow(IconData icon, String? text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 15,
          color: Appcolor.primaryColor,
        ),
        SizedBox(width: 4),
        Text(
          text ?? '',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Appcolor.secondaryColor,
          ),
        ),
      ],
    );
  }

  static Widget orderInfo(String? label, String? text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Row(
        children: [
          Text(
            label ?? '',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          Spacer(),
          Text(
            text ?? '',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Appcolor.secondaryColor,
            ),
          ),
        ],
      ),
    );
  }

  static Widget buildButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
              child: AppButton.primarybUtton(context,
                  foregroundColor: Appcolor.secondaryColor,
                  backgroundColor: Appcolor.whiteColor,
                  borderColor: Appcolor.secondaryColor,
                  onTap: () {},
                  iconPath: "assets/icons/download.svg",
                  title: "Save Ticket")),
          SizedBox(
            width: 10,
          ),
          Expanded(
              child: AppButton.primarybUtton(context,
                  foregroundColor: Appcolor.whiteColor,
                  backgroundColor: Appcolor.primaryColor,
                  onTap: () {},
                  iconPath: "assets/icons/Vector.svg",
                  title: "Share")),
        ],
      ),
    );
  }

  static Widget eventCard({
    required TicketModel ticket,
    String artistName = 'Altanito Salami',
    String artistImage = 'assets/images/profile_pic1.png',
    String description =
        'Join us for three days of amazing music, food, and fun at the annual Summer Music Festival. Featuring top artists from around the world, this is an event you won\'t want to miss!',
    VoidCallback? onViewDetails,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Event Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(height: 12),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Appcolor.secondaryColor.withOpacity(0.07),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.asset(
                      ticket.image ?? '',
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: Appcolor.primaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        ticket.badge ?? '',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: ClipOval(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.favorite_border,
                            color: Appcolor.whiteColor,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.45),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: AssetImage(artistImage),
                                backgroundColor: Colors.grey[300],
                                child: Icon(Icons.person,
                                    size: 14, color: Appcolor.whiteColor),
                              ),
                              SizedBox(width: 6),
                              Text(
                                artistName,
                                style: TextStyle(
                                  color: Appcolor.whiteColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ticket.title ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Appcolor.primaryColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: onViewDetails ?? () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Appcolor.primaryColor,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'View Event Details',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
