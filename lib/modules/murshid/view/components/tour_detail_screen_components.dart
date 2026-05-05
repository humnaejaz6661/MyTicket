import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/controller/event_screen_controller.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/view/review_screen.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_screen_controller.dart';
import 'package:my_ticket/modules/murshid/model/murshid_detail_model.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';

class TourDetailScreenComponents {
  static Widget tourDetail(
      final MurshidScreenModel tour, final MurshidScreenModel guide) {
    MurshidScreenController controller = Get.find<MurshidScreenController>();
    return Column(
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Appcolor.primaryColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                tour.type!,
                style: TextStyle(
                  color: Appcolor.whiteColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () => controller
                  .toggleFavourite(controller.selectedEventIndex.value),
              child: Icon(
                controller.isFavourite[controller.selectedEventIndex.value]
                    ? Icons.favorite
                    : Icons.favorite_border,
                size: 23,
                color:
                    controller.isFavourite[controller.selectedEventIndex.value]
                        ? Appcolor.red
                        : Appcolor.red,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                tour.name!,
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Appcolor.secondaryColor),
              ),
              tourInfo(Icons.access_time, "${tour.hours ?? 0} hours"),
              SizedBox(
                height: 8,
              ),
              tourInfo(Icons.location_on_outlined, tour.location ?? ""),
              SizedBox(
                height: 8,
              ),
              tourInfo(Icons.accessibility_new_outlined,
                  "Hosted by ${guide.name ?? ""}"),
              SizedBox(
                height: 8,
              ),
              tourInfo(
                  Icons.language_outlined, guide.languages?.join(", ") ?? ""),
              SizedBox(
                height: 12,
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "${guide.price?.toInt() ?? 0} OMR  ",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Appcolor.primaryColor,
                      ),
                    ),
                    TextSpan(
                      text: "per group (${guide.tourists ?? 0} tourists)",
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
        )
      ],
    );
  }

  static tourInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          color: Appcolor.primaryColor,
          size: 18,
        ),
        SizedBox(
          width: 4,
        ),
        Text(
          text,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
        )
      ],
    );
  }

  static Widget buildTitle(MurshidDetailModel section) {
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

  static Widget buildDescription(MurshidDetailModel section, int index) {
    final MurshidScreenController controller = Get.find();

    return Column(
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
        if (section.description != null)
          Text(
            section.description ?? "",
            style: TextStyle(
              fontSize: 14,
              color: Appcolor.secondaryColor,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
      ],
    );
  }

  static Widget buildBullets(MurshidDetailModel section) {
    return Container(
      //margin: EdgeInsets.only(bottom: 16),
      // padding: EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.title != null)
            Padding(
              padding: EdgeInsets.only(bottom: 5, top: 8),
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
                    padding: EdgeInsets.only(top: 6, right: 10, left: 10),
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

  static Widget buildBulletWithNotes(MurshidDetailModel section) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.title != null)
            Text(
              section.title!,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Appcolor.primaryColor),
            ).marginOnly(bottom: 10),
          Row(
            children: [
              SvgPicture.asset(
                section.titleIcon!,
                height: 20,
              ).marginOnly(right: 10),
              if (section.bulletsText != null)
                Text(
                  section.bulletsText!.join(""),
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Appcolor.secondaryColor),
                ),
            ],
          ),
          // SizedBox(
          //   height: ,
          // ),
          if (section.note != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Text(
                section.note!,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Appcolor.primaryColor),
              ).marginOnly(bottom: 2),
            ),
          if (section.notetext != null)
            Text(
              section.notetext!,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Appcolor.secondaryColor),
            )
        ],
      ),
    );
  }

  static Widget buildReviews(MurshidScreenModel guide, BuildContext context) {
    final MurshidScreenController controller =
        Get.find<MurshidScreenController>();

    return Column(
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
                  //  onTap: () => Get.to(() => ReviewScreen(
                  //    event: EventModel(image: "", title: guide.name ?? ""))),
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
          backgroundColor: Colors.transparent,
          borderColor: Appcolor.black,
          onTap: () {
            // controller.login();
          },
          title: "Load More Reviews",
        ),
        SizedBox(
          height: 10,
        ),
      ],
    );
  }

  static Widget eventAd(final MurshidScreenModel event) {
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
}
