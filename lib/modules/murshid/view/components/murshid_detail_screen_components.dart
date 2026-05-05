import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/event_detail_model.dart';
import 'package:my_ticket/modules/experience/model/experience_detail_model.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_screen_controller.dart';
import 'package:my_ticket/modules/murshid/model/murshid_detail_model.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';
import 'package:my_ticket/modules/murshid/view/tour_detail_screen.dart';

class MurshidDetailScreenComponents {
  static Widget guideProfile(MurshidScreenModel guide) {
    return Container(
      //margin: EdgeInsets.only(top: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Image.asset(
              guide.image!,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  guide.name!,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Appcolor.primaryColor,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on,
                        size: 17, color: Appcolor.primaryColor),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        guide.location!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Appcolor.secondaryColor),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.language,
                        size: 15, color: Appcolor.primaryColor),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        guide.languages!.join(", "),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Appcolor.secondaryColor),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 7),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "${guide.price!.toInt()} OMR ",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Appcolor.secondaryColor,
                        ),
                      ),
                      TextSpan(
                        text: "per group (${guide.tourists} tourists)",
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

  static Widget buildDescription(MurshidDetailModel section, int index) {
    final MurshidScreenController controller = Get.find();
    return Obx(() {
      final isExpanded = controller.expandedMap[index] ?? false;

      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (section.title != null) ...[
              Text(
                section.title!,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor,
                ),
              ),
              SizedBox(height: 8),
            ],
            // if (section.showSeeMore != true)
            //   Text(
            //     section.description ?? "",
            //     style: TextStyle(
            //       fontSize: 12,
            //       fontWeight: FontWeight.w400,
            //       color: Appcolor.secondaryColor,
            //       height: 1.5,
            //     ),
            //   ),
            if (section.showSeeMore == true)
              GestureDetector(
                onTap: () => controller.toggleSeeMore(index),
                child: isExpanded
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            section.description ?? "",
                            style: TextStyle(
                              fontSize: 14,
                              color: Appcolor.secondaryColor,
                              height: 1.5,
                            ),
                          ),
                          SizedBox(height: 4),
                          // Text(
                          //   "",
                          //   style: TextStyle(
                          //     color: Appcolor.primaryColor,
                          //     fontWeight: FontWeight.w700,
                          //     fontSize: 14,
                          //   ),
                          // ),
                        ],
                      )
                    : RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 14,
                            color: Appcolor.secondaryColor,
                            height: 1.5,
                          ),
                          children: [
                            TextSpan(
                              text: (section.description ?? "").length > 307
                                  ? '${section.description!.substring(0, 307)} '
                                  : section.description ?? "",
                            ),
                            if ((section.description ?? "").length > 307)
                              TextSpan(
                                text: "Read More",
                                style: TextStyle(
                                  color: Appcolor.primaryColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                          ],
                        ),
                      ),
              ),
          ],
        ),
      );
    });
  }

  static Widget buildBullets(MurshidDetailModel section) {
    return Container(
      padding: EdgeInsets.only(right: 14, top: 12),
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.title != null)
            Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                section.title!,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor,
                ),
              ),
            ),
          ...section.bulletsText!.map(
            (text) => Padding(
              padding: EdgeInsets.symmetric(vertical: 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 6, right: 10),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Appcolor.black,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,

                        color: Appcolor.secondaryColor,
                        //   height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget buildTitle(MurshidDetailModel section) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 12,
      ),
      child: Text(
        section.title ?? "",
        //textAlign: TextAlign.left,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: Appcolor.primaryColor,
        ),
      ),
    );
  }

  static Widget buildTours(String guideName, List<MurshidScreenModel> tours,
      MurshidScreenModel guide) {
    MurshidScreenController controller = Get.find<MurshidScreenController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Text(
            "Tours Provided by $guideName",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Appcolor.primaryColor,
            ),
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          height: 275,
          child: ListView.builder(
            padding: EdgeInsets.only(left: 16),
            scrollDirection: Axis.horizontal,
            itemCount: controller.tours.length,
            itemBuilder: (context, index) {
              final tour = tours[index];
              return GestureDetector(
                onTap: () {
                  Get.to(() => TourDetailScreen(
                        tour: tour,
                        guide: guide,
                      ));
                },
                child: Container(
                  width: 250,
                  margin: EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: Appcolor.whiteColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(10)),
                            child: Image.asset(
                              tour.image ?? "",
                              height: 170,
                              width: 250,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Appcolor.primaryColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(tour.type ?? "",
                                  style: TextStyle(
                                      color: Appcolor.whiteColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500)),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Obx(
                              () => GestureDetector(
                                onTap: () => controller.toggleFavourite(index),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(5),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(
                                        sigmaX: 10, sigmaY: 10),
                                    child: Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Appcolor.whiteColor
                                            .withOpacity(0.2),
                                        // shape: BoxShape.circle,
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
                            bottom: 10,
                            left: 15,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                                child: Container(
                                    padding: EdgeInsets.only(
                                        left: 10,
                                        right: Get.height * .1,
                                        top: 6,
                                        bottom: 6),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          guide.image!,
                                          height: 30,
                                        ).marginOnly(right: 3),
                                        Text(
                                          guideName ?? "",
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: Appcolor.whiteColor),
                                        )
                                      ],
                                    )),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tour.name ?? "",
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w900)),
                            SizedBox(height: 6),
                            Row(children: [
                              Icon(Icons.access_time,
                                  size: 13, color: Appcolor.primaryColor),
                              SizedBox(width: 4),
                              Text("${tour.hours ?? 0} hours",
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Appcolor.secondaryColor)),
                            ]),
                            SizedBox(height: 3),
                            Row(children: [
                              Icon(Icons.location_on,
                                  size: 13, color: Appcolor.primaryColor),
                              SizedBox(width: 4),
                              Text(tour.location ?? "",
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Appcolor.secondaryColor)),
                            ]),
                            SizedBox(height: 3),
                            Row(children: [
                              Icon(Icons.group,
                                  size: 13, color: Appcolor.primaryColor),
                              SizedBox(width: 4),
                              Text(tour.audience ?? "",
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Appcolor.secondaryColor)),
                            ]),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
