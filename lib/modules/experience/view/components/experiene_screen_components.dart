import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';

class ExperieneScreenComponents {
  static Widget RecommendedEventCardd(
      {required BuildContext context,
      required ExperienceScreenModel experience,
      required int index}) {
    ExperienceScreenController controller =
        Get.find<ExperienceScreenController>();

    return GestureDetector(
      onTap: () => controller.selectEvent(experience),
      child: Container(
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
                    experience.image,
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
                      experience.category ?? "",
                      style: TextStyle(
                        color: Colors.white,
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
                              Image.asset(experience.profile ?? "")
                                  .marginOnly(right: 3),
                              Text(
                                experience.name ?? "",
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
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    experience.title,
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
                        "assets/icons/time.svg",
                        height: 14,
                      ),
                      SizedBox(width: 6),
                      Text(
                        experience.time ?? "",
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
                        "assets/icons/calendar_outline.svg",
                        height: 14,
                      ),
                      SizedBox(width: 6),
                      Text(
                        experience.dateTime ?? experience.date ?? "",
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
                        "assets/icons/location.svg",
                        height: 14,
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
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        experience.amount == 0
                            ? "Free"
                            : "From \$${experience.amount!.toInt()}",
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
                          controller.selectEvent(experience);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolor.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 0),
                            minimumSize: Size(0, 30),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                        child: Text(
                          "Book Now",
                          style: TextStyle(
                            color: Appcolor.whiteColor,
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
      ),
    );
  }
}
