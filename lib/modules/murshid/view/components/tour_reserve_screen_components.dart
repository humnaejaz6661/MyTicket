import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_screen_controller.dart';
import 'package:my_ticket/modules/murshid/controller/tour_reserve_screen_controller.dart';

import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';
import 'package:ticket_widget_plus/source/ticket_widget.dart';

class TourReserveScreenComponents {
  static Widget reserveInfoCard(MurshidScreenModel reserve,
      BuildContext context, MurshidScreenModel tour) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              tour.image ?? "",
              width: MediaQuery.of(context).size.width * .34,
              height: MediaQuery.of(context).size.height * .15,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tour.name ?? "",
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
                    Icon(
                      Icons.location_on_outlined,
                      color: Appcolor.primaryColor,
                      size: 15,
                    ),
                    SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        tour.location ?? "",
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
                    Icon(
                      Icons.access_time_outlined,
                      color: Appcolor.primaryColor,
                      size: 15,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "${tour.hours ?? 0} hours",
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
                    Icon(
                      Icons.accessibility_new_outlined,
                      color: Appcolor.primaryColor,
                      size: 15,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Hosted by ${reserve.name ?? ""}",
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
                    Icon(
                      Icons.language_outlined,
                      color: Appcolor.primaryColor,
                      size: 15,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        reserve.languages?.join(", ") ?? "",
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
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "${tour.price?.toInt() ?? 0} OMR ",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Appcolor.primaryColor,
                        ),
                      ),
                      TextSpan(
                        text: "per group (${tour.tourists ?? 0} tourists)",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // static Widget dropdownButton(MurshidScreenModel guide){
  //       final TourReserveScreenController controller =
  //       Get.find<TourReserveScreenController>();
  //       return DropdownButton(items: , onChanged: onChanged)

  // }
  static Widget dropDownList(MurshidScreenModel guide) {
    final TourReserveScreenController controller =
        Get.find<TourReserveScreenController>();

    return Obx(() => Padding(
          padding: EdgeInsets.symmetric(horizontal: 0),
          child: Container(
            decoration: BoxDecoration(
              color: Appcolor.whiteColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Appcolor.strokeColor),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: DropdownButton<String>(
              isExpanded: true,
              underline: SizedBox.shrink(),
              hint: Text(
                "Select one language",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              icon:
                  Icon(Icons.keyboard_arrow_down, color: Appcolor.primaryColor),
              value: controller.selectedLanguage.value,
              borderRadius: BorderRadius.circular(12),
              dropdownColor: Appcolor.whiteColor,
              menuMaxHeight: 200,
              selectedItemBuilder: (context) {
                return (guide.languages ?? []).map((lang) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      lang,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Appcolor.secondaryColor,
                      ),
                    ),
                  );
                }).toList();
              },
              items: (guide.languages ?? []).map((lang) {
                final bool isSelected =
                    controller.selectedLanguage.value == lang;

                return DropdownMenuItem<String>(
                  value: lang,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Appcolor.primaryColor
                                : Colors.grey.shade300,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          lang,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight:
                                isSelected ? FontWeight.w500 : FontWeight.w400,
                            color: isSelected
                                ? Appcolor.primaryColor
                                : Appcolor.secondaryColor,
                          ),
                        ),
                        Spacer(),
                      ],
                    ),
                  ),
                );
              }).toList(),
              onChanged: controller.selectLanguage,
            ),
          ),
        ));
  }

  static Widget touristCounter() {
    final TourReserveScreenController controller = Get.find();
    return Obx(() => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => controller.decrementTourist(),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Appcolor.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  child: Icon(Icons.remove,
                      color: Appcolor.primaryColor, size: 18),
                ),
              ),
              Expanded(
                child: Text(
                  controller.touristCount.value.toString(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Appcolor.secondaryColor,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => controller.incrementTourist(),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Appcolor.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child:
                      Icon(Icons.add, color: Appcolor.primaryColor, size: 18),
                ),
              ),
            ],
          ),
        ));
  }

  static Widget totalTicket(BuildContext context, MurshidScreenModel tour) {
    final TourReserveScreenController controller =
        Get.find<TourReserveScreenController>();

    const int tax = 12;

    return Obx(() {
      final double basePrice =
          (tour.price ?? 0) * controller.touristCount.value;
      final double total = basePrice + tax;

      return Ticket(
        backgroundColor: Appcolor.selectedBackground,
        ticketHeight: MediaQuery.of(context).size.height * .18,
        numberOfSmallClips: 0,
        smallClipRadius: 0,
        circlePosition: 0.54,
        borderRadius: 15,
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ticketAmount('Based Price', '${basePrice.toInt()} OMR'),
            ticketAmount('Tax', '$tax OMR'),
            SizedBox(height: 20),
            ticketAmount('Total', '${total.toInt()} OMR',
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
