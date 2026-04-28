import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';
import 'package:my_ticket/modules/event/view/components/event_detail_screen_components.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';

class BookTicketScreenOneComponents {
  static Widget eventInfoCard(ExperienceScreenModel experience) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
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
              experience.image,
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
                  experience.title,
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
                        experience.date ?? "",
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
                        experience.location ?? "",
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
                        experience.dateTime ?? experience.time ?? "",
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

  static Widget ticketCard({
    required TicketModel ticket,
    required int index,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ticket.backgroundColor,
        borderRadius: BorderRadius.circular(16),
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
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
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
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      child: Icon(Icons.remove, size: 18),
                    ),
                    SizedBox(width: 10),
                    SizedBox(width: 10),
                    GestureDetector(
                      child: Icon(Icons.add, size: 18),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
