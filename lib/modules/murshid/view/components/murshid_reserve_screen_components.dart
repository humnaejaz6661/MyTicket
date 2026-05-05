import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_reserve_screen_controller.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';

class MurshidReserveScreenComponents {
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
          ClipOval(
            child: Image.asset(
              reserve.image ?? "",
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reserve.name ?? "",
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
                        reserve.location ?? "",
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

  static Widget dropDownList(MurshidReserveScreenController controller) {
    return Column(
      children: [
        Obx(() => Container(
              padding: EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Appcolor.strokeColor),
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton<String>(
                value: controller.selectedTourType.value,
                hint: Text(
                  'Select tour type',
                  style: TextStyle(color: Colors.grey),
                ),
                isExpanded: true,
                underline: SizedBox(),
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Appcolor.primaryColor,
                ),
                borderRadius: BorderRadius.circular(10),
                items: controller.tourTypes.map((String tour) {
                  return DropdownMenuItem<String>(
                    value: tour,
                    child: Text(tour),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  controller.selectTour(newValue);
                },
                selectedItemBuilder: (context) {
                  return controller.tourTypes.map((tour) {
                    return Padding(
                      padding: EdgeInsets.only(top: 13, left: 4, bottom: 8),
                      child: Text(
                        tour,
                        style: TextStyle(
                          fontSize: 14,
                          color: Appcolor.secondaryColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }).toList();
                },
              ),
            )),
      ],
    );
  }

  static Widget dropDownListDuration(
      MurshidReserveScreenController controller) {
    return Column(
      children: [
        Obx(() => Container(
              padding: EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Appcolor.strokeColor),
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton<String>(
                value: controller.selectedDuration.value,
                hint: Text(
                  'Choose Duration',
                  style: TextStyle(color: Colors.grey),
                ),
                isExpanded: true,
                underline: SizedBox(),
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: Appcolor.primaryColor,
                ),
                borderRadius: BorderRadius.circular(10),
                items: controller.duration.map((String tour) {
                  return DropdownMenuItem<String>(
                    value: tour,
                    child: Text(tour),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  controller.selectDuration(newValue);
                },
                selectedItemBuilder: (context) {
                  return controller.duration.map((tour) {
                    return Padding(
                      padding: EdgeInsets.only(top: 13, left: 4, bottom: 8),
                      child: Text(
                        tour,
                        style: TextStyle(
                          fontSize: 14,
                          color: Appcolor.secondaryColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }).toList();
                },
              ),
            )),
      ],
    );
  }
}
