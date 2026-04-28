import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:my_ticket/modules/experience/model/experience_detail_model.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';
import 'package:my_ticket/modules/home/controller/home_screen_controller.dart';
import 'package:my_ticket/modules/home/view/components/home_screen_components.dart';

class ExperienceDetailScreenComponents {
  static Widget buildTitle(ExperienceDetailModel section) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12, left: 10),
      child: Text(
        section.title ?? "",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Appcolor.primaryColor,
        ),
      ),
    );
  }

  static Widget buildDescription(ExperienceDetailModel section, int index) {
    final ExperienceScreenController controller = Get.find();
    return Obx(() {
      final isExpanded = controller.expandedMap[index] ?? false;

      return Padding(
        padding: EdgeInsets.only(bottom: 16, right: 14, left: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (section.title != null) ...[
              Text(
                section.title!,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor,
                ),
              ),
              SizedBox(height: 8),
            ],
            if (section.showSeeMore != true)
              Text(
                section.description ?? "",
                style: TextStyle(
                  fontSize: 14,
                  color: Appcolor.secondaryColor,
                  height: 1.5,
                ),
              ),
            if (section.showSeeMore == true)
              GestureDetector(
                onTap: () => controller.expandedMap[index] = !isExpanded,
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
                          Text(
                            "See Less",
                            style: TextStyle(
                              color: Appcolor.primaryColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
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
                              text: (section.description ?? "").length > 150
                                  ? '${section.description!.substring(0, 150)}......... '
                                  : section.description ?? "",
                            ),
                            if ((section.description ?? "").length > 150)
                              TextSpan(
                                text: "See More",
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

  static Widget buildBullets(ExperienceDetailModel section) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                section.title!,
                style: TextStyle(
                  fontSize: 20,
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
                        fontSize: 14,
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

  static Widget buildCheckbox(ExperienceDetailModel section) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(14),
      color: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                section.title!,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor,
                ),
              ),
            ),
          ...section.includes!.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 10, top: 1),
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(
                      entry.value ? Icons.check : Icons.close,
                      size: 16,
                      color: entry.value ? Colors.green : Colors.red,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      entry.key,
                      style: TextStyle(
                        fontSize: 14,
                        color: Appcolor.secondaryColor,
                        height: 1.4,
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

  static Widget buildTicketRow() {
    final ExperienceScreenController controller = Get.find();

    //padding: EdgeInsets.symmetric(vertical: 12, horizontal: 14),
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.only(left: 16, right: 6),
      child: Row(
        children: controller.tickets.map((ticket) {
          return Container(
            width: 160,
            margin: EdgeInsets.only(right: 10),
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: BoxDecoration(
              color: ticket.backgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  ticket.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: ticket.titleColor,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  ticket.description,
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                    color: Appcolor.secondaryColor,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Includes:",
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: ticket.titleColor,
                  ),
                ),
                SizedBox(height: 2),
                ...ticket.includes.map(
                  (item) => Padding(
                    padding: EdgeInsets.only(left: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("• ", style: TextStyle(fontSize: 10)),
                        Expanded(
                          child: Text(
                            item,
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w500,
                              color: Appcolor.secondaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 8),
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
          );
        }).toList(),
      ),
    ).marginOnly(bottom: 16);
  }

  // static Widget buildReviews(EventModel event) {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(horizontal: 14),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           "Customer Reviews",
  //           style: TextStyle(
  //             fontSize: 20,
  //             fontWeight: FontWeight.w900,
  //             color: Appcolor.primaryColor,
  //           ),
  //         ),
  //         SizedBox(height: 10),
  //         Row(
  //           children: [
  //             Text(
  //               "4.5",
  //               style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
  //             ),
  //             SizedBox(width: 10),
  //             Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Row(
  //                   children: List.generate(5, (index) {
  //                     double rating = 4.5;
  //                     if (index < rating.floor()) {
  //                       return Icon(Icons.star, color: Colors.orange, size: 18);
  //                     } else if (index < rating && rating - index >= 0.5) {
  //                       return Icon(Icons.star_half,
  //                           color: Colors.orange, size: 18);
  //                     } else {
  //                       return Icon(Icons.star_border,
  //                           color: Colors.orange, size: 18);
  //                     }
  //                   }),
  //                 ),
  //                 Text(
  //                   "Based on 578 Reviews",
  //                   style: TextStyle(
  //                       fontSize: 12,
  //                       color: Appcolor.secondaryColor,
  //                       fontWeight: FontWeight.w700),
  //                 ),
  //               ],
  //             ),
  //             Spacer(),
  //             Icon(
  //               Icons.edit_outlined,
  //               size: 20,
  //               color: Appcolor.primaryColor,
  //             ).marginOnly(right: 3),
  //             GestureDetector(
  //               onTap: () => Get.to(() => ReviewScreen(event: event)),
  //               child: Column(
  //                 children: [
  //                   Text(
  //                     "Review",
  //                     style: TextStyle(
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.w700,
  //                         color: Appcolor.primaryColor),
  //                   ),
  //                   Container(
  //                     height: 1,
  //                     width: 45,
  //                     color: Appcolor.primaryColor,
  //                   )
  //                 ],
  //               ),
  //             )
  //           ],
  //         ),
  //         SizedBox(height: 16),
  //         ListView.separated(
  //           shrinkWrap: true,
  //           physics: NeverScrollableScrollPhysics(),
  //           itemCount: 2,
  //           separatorBuilder: (_, __) => SizedBox(height: 12),
  //           itemBuilder: (_, index) {
  //             final reviews = [
  //               {
  //                 "name": "Nathan",
  //                 "date": "July 28, 2023",
  //                 "rating": 4.8,
  //                 // "avatarUrl": "assets/images/review_profile.png",
  //                 "comment":
  //                     "Battery life is amazing. Build quality is fantastic. Perfect fit for my needs."
  //               },
  //               {
  //                 "name": "Sarah",
  //                 "date": "August 3, 2023",
  //                 "rating": 4.5,
  //                 // "avatarUrl": "assets/images/review_profile.png",
  //                 "comment":
  //                     "Great product overall. Very smooth performance. Highly recommend!"
  //               },
  //             ];
  //             final review = reviews[index];

  //             return Container(
  //               padding: EdgeInsets.all(14),
  //               decoration: BoxDecoration(
  //                 color: Colors.transparent,
  //                 borderRadius: BorderRadius.circular(14),
  //                 border: Border.all(color: Colors.grey[200]!),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Row(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       ClipOval(
  //                         // radius: 22,
  //                         // backgroundColor: Colors.grey[300],
  //                         child: Image.asset(
  //                           "assets/images/review_profile.png",
  //                           height: 44,
  //                           width: 44,
  //                           fit: BoxFit.cover,
  //                         ),
  //                       ),
  //                       SizedBox(width: 10),
  //                       Expanded(
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             Text(
  //                               review["name"] as String,
  //                               style: TextStyle(
  //                                   fontWeight: FontWeight.w600, fontSize: 16),
  //                             ),
  //                             Text(
  //                               review["date"] as String,
  //                               style: TextStyle(
  //                                   fontSize: 10,
  //                                   fontWeight: FontWeight.w400,
  //                                   color: Color(0xff9E9E9E)),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                       Container(
  //                         padding:
  //                             EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  //                         decoration: BoxDecoration(
  //                           color: Appcolor.primaryColor,
  //                           borderRadius: BorderRadius.circular(8),
  //                         ),
  //                         child: Row(
  //                           children: [
  //                             Icon(Icons.star,
  //                                 color: Color(0xffFCC317), size: 14),
  //                             SizedBox(width: 3),
  //                             Text(
  //                               review["rating"].toString(),
  //                               style: TextStyle(
  //                                   color: Colors.white,
  //                                   fontWeight: FontWeight.bold,
  //                                   fontSize: 13),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                   SizedBox(height: 10),
  //                   Text(
  //                     review["comment"] as String,
  //                     style: TextStyle(
  //                         fontSize: 12,
  //                         fontWeight: FontWeight.w400,
  //                         color: Appcolor.secondaryColor,
  //                         height: 1.5),
  //                   ),
  //                 ],
  //               ),
  //             );
  //           },
  //         ),
  //         SizedBox(height: 12),
  //         // AppButton.primarybUtton(

  //         // ),
  //         ElevatedButton(
  //           onPressed: () {},
  //           style: ElevatedButton.styleFrom(
  //             minimumSize: Size(double.infinity, 48),
  //             shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(12)),
  //             side: BorderSide(color: Appcolor.black),
  //           ),
  //           child: Text(
  //             "Load More Reviews",
  //             style: TextStyle(
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.w900,
  //                 color: Appcolor.secondaryColor),
  //           ),
  //         ),
  //         SizedBox(height: 16),
  //       ],
  //     ),
  //   );
  // }
  static Widget buildReviews(
      final ExperienceScreenModel experience, BuildContext context) {
    final ExperienceScreenController controller = Get.find();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Customer Reviews",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Appcolor.primaryColor,
            ),
          ),
          SizedBox(height: 10),
          Obx(() => Row(
                children: [
                  Text(
                    controller.overallRating.value.toString(),
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: Appcolor.primaryColor),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: List.generate(5, (index) {
                          double rating = controller.overallRating.value;
                          if (index < rating.floor()) {
                            return Icon(Icons.star,
                                color: Colors.orange, size: 18);
                          } else if (index < rating && rating - index >= 0.5) {
                            return Icon(Icons.star_half,
                                color: Colors.orange, size: 18);
                          } else {
                            return Icon(Icons.star_border,
                                color: Colors.orange, size: 18);
                          }
                        }),
                      ),
                      Obx(() => Text(
                            "Based on ${controller.totalReviews.value} Reviews",
                            style: TextStyle(
                              fontSize: 12,
                              color: Appcolor.secondaryColor,
                              fontWeight: FontWeight.w700,
                            ),
                          )),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.edit_outlined,
                          size: 20, color: Appcolor.primaryColor)
                      .marginOnly(right: 3),
                  GestureDetector(
                    //onTap: () => Get.to(() => ReviewScreen(experience: event)),
                    child: Column(
                      children: [
                        Text(
                          "Review",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Appcolor.primaryColor,
                          ),
                        ),
                        Container(
                            height: 1, width: 45, color: Appcolor.primaryColor)
                      ],
                    ),
                  ),
                ],
              )),
          SizedBox(height: 16),
          Obx(() => ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: controller.reviews.length,
                separatorBuilder: (_, __) => SizedBox(height: 12),
                itemBuilder: (_, index) {
                  final review = controller.reviews[index];
                  return Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipOval(
                              child: Image.asset(
                                review.avatarUrl!,
                                height: 44,
                                width: 44,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    review.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    review.date,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xff9E9E9E),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Appcolor.primaryColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.star,
                                      color: Appcolor.yellow2, size: 14),
                                  SizedBox(width: 3),
                                  Text(
                                    review.rating.toString(),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          review.comment,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Appcolor.secondaryColor,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              )),
          SizedBox(
            height: 12,
          ),
          AppButton.primarybUtton(
            context,
            foregroundColor: Appcolor.black,
            backgroundColor: Appcolor.whiteColor,
            borderColor: Appcolor.black,
            onTap: () {
              // controller.login();
            },
            title: "Load More Reviews",
          ),
        ],
      ),
    );
  }

  static Widget eventAd(
    final ExperienceScreenModel experience,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 6),
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 98,
            height: 92,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/event_img3.png",
                  width: 95,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Add your business here",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Appcolor.secondaryColor,
                  ),
                ),
                SizedBox(height: 6),
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Text(
                        "Sign up/ refer a business",
                        style: TextStyle(
                          fontSize: 10,
                          color: Appcolor.primaryColor,
                          decoration: TextDecoration.underline,
                          decorationThickness: 1.6,
                          decorationColor: Appcolor.primaryColor,
                          fontWeight: FontWeight.w500,
                          height: 2,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right,
                        color: Appcolor.primaryColor,
                        size: 16,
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

  static Widget avatarStack() {
    final List<String> avatars = [
      "assets/images/image1.png",
      "assets/images/image2.png",
      "assets/images/image3.png",
      "assets/images/image4.png",
    ];

    double avatarSize = 24;
    double overlap = 20.0;

    int totalItems = avatars.length + 1;
    double totalWidth = overlap * (totalItems - 1) + avatarSize + 20;

    return SizedBox(
      height: avatarSize + 4,
      width: totalWidth,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ...List.generate(avatars.length, (index) {
            return Positioned(
              left: index * overlap,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Appcolor.whiteColor, width: 0.5),
                ),
                child: CircleAvatar(
                  radius: avatarSize / 2,
                  backgroundImage: AssetImage(avatars[index]),
                ),
              ),
            );
          }),
          Positioned(
            left: avatars.length * overlap,
            top: 2,
            child: Container(
              height: 27,
              width: 27,
              padding: EdgeInsets.symmetric(
                horizontal: 2,
              ),
              decoration: BoxDecoration(
                color: Appcolor.primaryColor,
                shape: BoxShape.circle,
                border: Border.all(color: Appcolor.whiteColor, width: 1),
              ),
              alignment: Alignment.center,
              child: Text(
                "+100",
                style: TextStyle(
                  color: Appcolor.whiteColor,
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    ).marginOnly(bottom: 10, top: 10);
  }

  static Widget buildList() {
    HomeScreenController controller = HomeScreenController();
    return Column(
      children: [
        HomeScreenComponents.seeAllText("Recommended For You")
            .paddingOnly(bottom: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.recommendedEvent.length,
          itemBuilder: (context, index) {
            final event = controller.recommendedEvent[index];
            return HomeScreenComponents.RecommendedEventCard(event);
          },
        ),
      ],
    ).paddingAll(16);
  }

  static Widget upComingExperience(ExperienceScreenModel item) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              item.image!,
              width: 80,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title!,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      color: Appcolor.secondaryColor),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/time.svg",
                      height: 12,
                    ),
                    SizedBox(width: 4),
                    Text(item.dateTime ?? "",
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: Appcolor.secondaryColor)),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/location.svg",
                      height: 12,
                    ),
                    SizedBox(width: 4),
                    Text(item.location ?? "",
                        style: TextStyle(
                            fontSize: 10, color: Appcolor.secondaryColor)),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'From \$${item.amount}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Appcolor.primaryColor,
                      ),
                    ).marginOnly(bottom: 8),
                    SizedBox(
                      height: 28,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Appcolor.primaryColor,
                          padding:
                              EdgeInsets.symmetric(horizontal: 0, vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'Book Now',
                          style: TextStyle(
                              fontSize: 10, color: Appcolor.whiteColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget gallery(BuildContext context) {
    final List<String> images = [
      'assets/images/gallery_image1.png',
      'assets/images/gallery_image2.png',
      'assets/images/gallery_image3.png',
      'assets/images/gallery_image4.png',
    ];
    return SizedBox(
      height: MediaQuery.of(context).size.height * .14,
      //  width: MediaQuery.of(context).size.width * .,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          return Container(
            width: 110,
            margin: EdgeInsets.only(right: 5),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                images[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    ).marginOnly(bottom: 10);
  }
}
