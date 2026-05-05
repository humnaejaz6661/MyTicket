import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/controller/event_screen_controller.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/view/components/event_detail_screen_components.dart';

class BookTicketScreenComponents {
  static Widget eventInfoCard(EventModel event) {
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
                        event.dateTime ?? event.time ?? "",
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

  static Widget RecommendedEventCardd(
      {required BuildContext context,
      required EventModel event,
      required int index}) {
    EventScreenController controller = Get.find<EventScreenController>();
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                child: Image.asset(
                  event.image ?? "",
                  height: MediaQuery.of(context).size.height * 0.21,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 12,
                left: 14,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Appcolor.primaryColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    event.category ?? "",
                    style: TextStyle(
                      color: Appcolor.whiteColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Obx(
                  () => GestureDetector(
                    onTap: () => controller.toggleFavourite(index),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Appcolor.whiteColor.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            controller.isFavourite[index]
                                ? Icons.favorite
                                : Icons.favorite_border,
                            size: 21,
                            color: controller.isFavourite[index]
                                ? Appcolor.red
                                : Appcolor.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 2,
                left: 15,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Container(
                        padding: EdgeInsets.only(
                            left: 16,
                            right: Get.height * .2,
                            top: 8,
                            bottom: 8),
                        decoration: BoxDecoration(
                          // color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Row(
                          children: [
                            Image.asset(event.profile ?? "")
                                .marginOnly(right: 3),
                            Text(
                              event.name ?? "",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white),
                            )
                          ],
                        )),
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
                  event.title ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Appcolor.secondaryColor,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/calendar_outline.svg",
                      height: 14,
                    ),
                    SizedBox(width: 6),
                    Text(
                      event.dateTime ?? event.date ?? "",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: Appcolor.secondaryColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/time.svg",
                      height: 14,
                    ),
                    SizedBox(width: 6),
                    Text(
                      event.time ?? "",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Appcolor.secondaryColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/location.svg",
                      height: 14,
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
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      event.amount == 0
                          ? "Free"
                          : "From \$${event.amount!.toInt()}",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Appcolor.primaryColor,
                      ),
                    ),
                    // SizedBox(
                    //   width: 20,
                    // ),
                    ElevatedButton(
                      onPressed: () {
                        //   Get.to(() => EventDetailScreen());
                        controller.selectEvent(event);
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Appcolor.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                          minimumSize: Size(0, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                      child: Text(
                        "Book Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    // AppButton.primarybUtton(
                    //   context,
                    //   backgroundColor: Appcolor.primaryColor,
                    //   foregroundColor: Appcolor.whiteColor,
                    //   height: 15,
                    //   width: 40,
                    //   onTap: () {
                    //     // controller.login();
                    //   },
                    //   title: "Book Now",
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
