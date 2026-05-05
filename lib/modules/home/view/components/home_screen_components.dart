import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/home/controller/home_screen_controller.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/home/model/story_model.dart';
import 'package:my_ticket/modules/home/view/story_screen.dart';

class HomeScreenComponents {
  static Widget storyList({required StoryModel story, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: () {
        Get.to(() => StoryView());
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage(story.image),
            ),
          ),
          SizedBox(
            width: 70,
            child: Text(
              story.name,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: Appcolor.secondaryColor,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  static Widget myCategoryItem(
      {required String title,
      required String iconPath,
      int? index,
      Widget? page}) {
    HomeScreenController controller = Get.find<HomeScreenController>();
    return Padding(
      padding: EdgeInsets.only(right: 20, top: 5),
      child: Center(
        child: GestureDetector(
          onTap: () {
            if (index != null) controller.changeIndex(index);
            if (page != null) Get.to(() => page);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                iconPath,
                height: 24,
                width: 24,
              ),
              SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget eventGrid(int index) {
    HomeScreenController homeScreenController =
        Get.find<HomeScreenController>();
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: homeScreenController.selectedTimeIndex.value == index
              ? Appcolor.selectedBackground
              : Colors.transparent,
          border: Border.all(
              color: homeScreenController.selectedTimeIndex.value == index
                  ? Appcolor.primaryColor
                  : Appcolor.strokeColor),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: GestureDetector(
          onTap: () => homeScreenController.selectedTimeIndex.value = index,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                homeScreenController.timeEvent[index],
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Appcolor.secondaryColor),
              ),
              SvgPicture.asset("assets/icons/calendar_outline.svg"),
            ],
          ),
        ),
      ),
    );
  }

  static Widget eventCard({
    required BuildContext context,
    required EventModel event,
  }) {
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

    return Container(
      width: MediaQuery.of(context).size.width * 0.75,
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Appcolor.secondaryColor.withOpacity(0.08),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(event.image ?? "", fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Appcolor.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        event.category ?? "",
                        style: TextStyle(
                          color: Appcolor.whiteColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Color.fromARGB(255, 132, 130, 130),
                      child: Icon(
                        Icons.favorite_border,
                        color: Appcolor.whiteColor,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      event.title ?? "",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      event.dateTime!,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Appcolor.secondaryColor),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      children: [
                        SizedBox(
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
                                      border: Border.all(
                                          color: Colors.white, width: 0.5),
                                    ),
                                    child: CircleAvatar(
                                      radius: avatarSize / 2,
                                      backgroundImage:
                                          AssetImage(avatars[index]),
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
                                    border: Border.all(
                                        color: Colors.white, width: 1),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    "+100",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ).marginOnly(bottom: 10, top: 10),
                        Spacer(),
                        Container(
                          height: 25,
                          width: 70,
                          decoration: BoxDecoration(
                              color: Appcolor.selectedBackground,
                              borderRadius: BorderRadius.circular(5)),
                          child: Center(
                            child: Text(
                              '\$${event.amount}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Appcolor.primaryColor,
                              ),
                            ),
                          ),
                        ).paddingSymmetric(horizontal: 13, vertical: 4)
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget seeAllText(String text) {
    return Row(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Appcolor.secondaryColor,
          ),
        ),
        Spacer(),
        Container(
            decoration: BoxDecoration(
                color: Appcolor.selectedBackground,
                borderRadius: BorderRadius.circular(5)),
            child: Row(
              children: [
                Text(
                  "See All",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Appcolor.primaryColor,
                  ),
                ).marginOnly(right: 9),
                SvgPicture.asset("assets/icons/arrow.svg")
              ],
            ).marginSymmetric(horizontal: 13, vertical: 4)),
      ],
    );
  }

  static Widget upComingExperience(EventModel item) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Appcolor.secondaryColor.withOpacity(0.06),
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
              item.image ?? "",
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
                  item.title ?? "",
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
                    Text(item.dateTime!,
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

  static Widget RecommendedEventCard(EventModel event) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        //color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              event.image ?? "",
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
                  event.title ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                    color: Appcolor.secondaryColor,
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/calendar_outline.svg",
                      height: 12,
                    ),
                    SizedBox(width: 4),
                    Text(
                      event.dateTime!,
                      style: TextStyle(
                        color: Appcolor.secondaryColor,
                        fontSize: 10,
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
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        event.location ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: Appcolor.secondaryColor, fontSize: 10),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Appcolor.selectedBackground,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              event.amount == 0 ? "Free" : "\$${event.amount}",
              style: TextStyle(
                color: Appcolor.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ).paddingOnly(bottom: 6)
        ],
      ),
    );
  }
}
