import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/home/controller/home_screen_controller.dart';
import 'package:my_ticket/modules/home/view/components/home_screen_components.dart';
import 'package:my_ticket/modules/event/view/event_filter_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
        init: HomeScreenController(),
        builder: (controller) {
          return Appbackground(
            showProfile: true,
            showBottomBar: true,
            child: SingleChildScrollView(
                child: Column(children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * .16,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(right: 14, left: 14, top: 13),
                  itemCount: controller.stories.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(right: 0),
                      child: HomeScreenComponents.storyList(
                        story: controller.stories[index],
                      ),
                    );
                  },
                ),
              ),
              Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        ClipRRect(
                          //  borderRadius: BorderRadius.circular(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset("assets/images/home_picc.png"),
                              Text(
                                "Salalah: Wadi Derbat,Jabal Samhan, & Sinkhole Private Tour",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: Appcolor.primaryColor,
                                    // letterSpacing: 0,
                                    height: 0),
                              ).marginOnly(top: 8),
                              Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    "Wed, 30 Apr, at 07:00PM",
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.grey,
                                        letterSpacing: 0),
                                  ).marginOnly(top: 7, left: 5)),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 90,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            physics: NeverScrollableScrollPhysics(),
                            children: controller.categories.map((item) {
                              return HomeScreenComponents.myCategoryItem(
                                title: item['title'] as String,
                                iconPath: item['icon'] as String,
                                index: item['index'] as int,
                                page: item['page'] as Widget,
                              );
                            }).toList(),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            "Find your next Event",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        GestureDetector(
                          //onTap: (){HomeScreenComponents.},
                          onTap: () => Get.to(EventFilterScreen()),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 4.4,
                            ),
                            itemCount: controller.timeEvent.length,
                            itemBuilder: (context, index) {
                              return HomeScreenComponents.eventGrid(index);
                            },
                          ).marginOnly(bottom: 10),
                        ),
                        HomeScreenComponents.seeAllText("Popular Now")
                            .paddingOnly(top: 10),
                      ],
                    ).paddingAll(16),

                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.35,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(left: 16),
                        itemCount: controller.events.length,
                        itemBuilder: (context, index) {
                          final event = controller.events[index];
                          return HomeScreenComponents.eventCard(
                            context: context,
                            event: event,
                          );
                        },
                      ),
                    ).paddingOnly(top: 10, bottom: 10),
                    HomeScreenComponents.seeAllText("Upcoming Experience")
                        .paddingAll(16),
                    // Upcoming exppppg
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.32,
                      child: GridView.builder(
                        padding: EdgeInsets.only(left: 16),
                        scrollDirection: Axis.horizontal,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisExtent: 270,
                            crossAxisSpacing: 0,
                            mainAxisSpacing: 6),
                        shrinkWrap: true,
                        itemCount: controller.upcomingEvent.length,
                        itemBuilder: (context, index) {
                          final item = controller.upcomingEvent[index];
                          return HomeScreenComponents.upComingExperience(item);
                        },
                      ),
                    ),
                    Column(
                      children: [
                        HomeScreenComponents.seeAllText("Recommended For You")
                            .paddingOnly(bottom: 10),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: controller.recommendedEvent.length,
                          itemBuilder: (context, index) {
                            final event = controller.recommendedEvent[index];
                            return HomeScreenComponents.RecommendedEventCard(
                                event);
                          },
                        ),
                      ],
                    ).paddingAll(16)
                  ]),
            ])),
          );
        });
  }
}
