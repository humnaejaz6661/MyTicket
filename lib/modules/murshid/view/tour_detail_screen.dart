import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/home/view/components/home_screen_components.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_screen_controller.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';
import 'package:my_ticket/modules/murshid/view/components/tour_detail_screen_components.dart';
import 'package:my_ticket/modules/murshid/model/murshid_detail_model.dart';
import 'package:my_ticket/modules/murshid/view/tour_reserve_screen.dart';
//import 'package:my_ticket/modules/event/model/event_model.dart';

class TourDetailScreen extends StatelessWidget {
  const TourDetailScreen({super.key, required this.guide, required this.tour});
  final MurshidScreenModel tour;
  final MurshidScreenModel guide;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MurshidScreenController>(
      builder: (controller) => Appbackground(
        showBackButton: true,
        title: "Event Detail",
        bottomBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Appcolor.whiteColor,
            border: Border(
              top: BorderSide(
                color: Colors.grey,
                width: 0.1,
              ),
            ),
          ),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'From ',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: guide.amount ?? "48 OMR",
                            style: TextStyle(
                              color: Appcolor.primaryColor,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      "Per Group",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    )
                  ],
                ),
                AppButton.primarybUtton(
                  context,
                  height: 50,
                  width: MediaQuery.of(context).size.width * 0.45,
                  foregroundColor: Appcolor.whiteColor,
                  backgroundColor: Appcolor.primaryColor,
                  onTap: () {
                    Get.to(() => TourReserveScreen(
                          guide: guide,
                          tour: tour,
                        ));
                  },
                  title: "Reserve",
                ),
              ],
            ),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * .25,
                child: PageView.builder(
                  onPageChanged: (index) => controller.changePage(index),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        child: Image.asset(
                          tour.image!,
                          fit: BoxFit.fill,
                          width: double.infinity,
                        ),
                      ),
                    );
                  },
                ),
              ).marginOnly(bottom: 10, top: 16),
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      return AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 2),
                        width: controller.currentPage.value == index ? 24 : 6,
                        height: controller.currentPage.value == index ? 4 : 6,
                        // height: controller.currentPage.value == i ? 6 : 6,
                        //   width: controller.currentPage.value == i ? 34 : 6,

                        // height: 8,
                        decoration: BoxDecoration(
                          color: controller.currentPage.value == index
                              ? Appcolor.primaryColor
                              : Appcolor.placeholderColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  )),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TourDetailScreenComponents.tourDetail(tour, guide),
                  ],
                ),
              ),
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.tourDetailSections.length,
                itemBuilder: (context, index) {
                  final section = controller.tourDetailSections[index];
                  Widget child = SizedBox.shrink();

                  switch (section.sectionType) {
                    case ItemType.description:
                      child = TourDetailScreenComponents.buildDescription(
                          section, index);
                      break;
                    case ItemType.bullets:
                      child = TourDetailScreenComponents.buildBullets(section);
                      break;
                    case ItemType.bulletsWithNote:
                      child = TourDetailScreenComponents.buildBulletWithNotes(
                          section);
                      break;
                    case ItemType.title:
                      child = TourDetailScreenComponents.buildTitle(section);
                      break;
                    case ItemType.reviews:
                      child = TourDetailScreenComponents.buildReviews(
                          guide, context);
                    default:
                      child = SizedBox.shrink();
                      break;
                  }

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: child,
                  );
                },
              ),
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
            ],
          ),
        ),
      ),
    );
  }
}
