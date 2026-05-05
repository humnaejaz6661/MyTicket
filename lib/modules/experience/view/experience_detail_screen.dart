import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:my_ticket/modules/experience/model/experience_detail_model.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';
import 'package:my_ticket/modules/experience/view/select_ticket_screen.dart';
import 'package:my_ticket/modules/experience/view/components/experience_detail_screen_components.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});
  final ExperienceScreenModel experience;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExperienceScreenController>(
      builder: (controller) => Appbackground(
        showBackButton: true,
        title: "Event Detail",
        bottomBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.transparent,
            // border: Border(
            //   top: BorderSide(color:, width: 1),
            // ),
          ),
          child: SafeArea(
            child: Row(
              //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'From ',
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                      TextSpan(
                        text:
                            '\$${experience.amount?.toStringAsFixed(0) ?? '0'}',
                        style: TextStyle(
                          color: Appcolor.primaryColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                AppButton.primarybUtton(
                  context,
                  height: 15,
                  width: MediaQuery.of(context).size.height * .19,
                  foregroundColor: Appcolor.whiteColor,
                  backgroundColor: Appcolor.primaryColor,
                  onTap: () {
                    Get.to(() => BookTicketScreenOne(experience: experience));
                  },
                  title: "Book Ticket",
                ),
              ],
            ),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // SizedBox(
              //   height: MediaQuery.of(context).size.height * .25,
              //   child: PageView.builder(
              //     onPageChanged: (index) => controller.changePage(index),
              //     itemCount: 3,
              //     itemBuilder: (context, index) {
              //       return ClipRRect(
              //         borderRadius: BorderRadius.all(Radius.circular(10)),
              //         child: Image.asset(
              //           event.image,
              //           fit: BoxFit.fill,
              //           width: double.infinity,
              //         ),
              //       );
              //     },
              //   ),
              // ).marginOnly(
              //   bottom: 10,
              // ),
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
                          experience.image,
                          fit: BoxFit.fill,
                          width: double.infinity,
                        ),
                      ),
                    );
                  },
                ),
              ).marginOnly(bottom: 10, top: 16),

              Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() => Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(3, (index) {
                                  return AnimatedContainer(
                                    duration: Duration(milliseconds: 300),
                                    margin: EdgeInsets.symmetric(horizontal: 2),
                                    width: controller.currentPage.value == index
                                        ? 24
                                        : 6,
                                    height:
                                        controller.currentPage.value == index
                                            ? 4
                                            : 6,
                                    // height: controller.currentPage.value == i ? 6 : 6,
                                    //   width: controller.currentPage.value == i ? 34 : 6,

                                    // height: 8,
                                    decoration: BoxDecoration(
                                      color:
                                          controller.currentPage.value == index
                                              ? Appcolor.primaryColor
                                              : Appcolor.placeholderColor,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  );
                                }),
                              )),
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Appcolor.primaryColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  experience.category!,
                                  style: TextStyle(
                                    color: Appcolor.whiteColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Spacer(),
                              Obx(
                                () => GestureDetector(
                                  onTap: () => controller.toggleFavourite(
                                      controller.selectedEventIndex.value),
                                  child: Icon(
                                    controller.isFavourite[
                                            controller.selectedEventIndex.value]
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    size: 23,
                                    color: controller.isFavourite[
                                            controller.selectedEventIndex.value]
                                        ? Appcolor.red
                                        : Appcolor.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            experience.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 24,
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
                                experience.date!,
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
                                "assets/icons/time.svg",
                                height: 14,
                              ),
                              SizedBox(width: 6),
                              Text(
                                experience.time!,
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
                              Text(
                                experience.location!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Appcolor.secondaryColor,
                                ),
                              ),
                            ],
                          ),
                          ExperienceDetailScreenComponents.avatarStack(),
                          Divider(
                            thickness: 1,
                            color: Appcolor.strokeColor,
                            indent: 3,
                            endIndent: 3,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              "Instant Booking",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                color: Appcolor.primaryColor,
                              ),
                            ).marginOnly(bottom: 4),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16, right: 16),
                            child: Text(
                              "Your booking will be made directly  from my ticket.com",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Appcolor.secondaryColor,
                              ),
                            ).marginOnly(bottom: 8),
                          ),
                          Divider(
                            thickness: 1,
                            color: Appcolor.strokeColor,
                            indent: 3,
                            endIndent: 3,
                          ),
                        ]),
                  ),
                  ListView.builder(
                      // padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.sections.length,
                      itemBuilder: (context, index) {
                        final section = controller.sections[index];
                        final bool isTicketRow =
                            section.sectionType == ItemType.ticketRow;
                        Widget child = SizedBox.shrink();

                        switch (section.sectionType) {
                          case ItemType.description:
                            child = ExperienceDetailScreenComponents
                                .buildDescription(section, index);
                            break;
                          case ItemType.bullets:
                            child =
                                ExperienceDetailScreenComponents.buildBullets(
                                    section);
                            break;
                          case ItemType.checkbox:
                            child =
                                ExperienceDetailScreenComponents.buildCheckbox(
                                    section);
                            break;
                          case ItemType.title:
                            child = ExperienceDetailScreenComponents.buildTitle(
                                section);
                            break;
                          case ItemType.ticketRow:
                            child = ExperienceDetailScreenComponents
                                .buildTicketRow();
                            break;
                          case ItemType.reviews:
                            child =
                                ExperienceDetailScreenComponents.buildReviews(
                                    experience, context);
                            break;
                          case ItemType.ad:
                            child = ExperienceDetailScreenComponents.eventAd(
                                experience);
                            break;
                          case ItemType.gallery:
                            child = ExperienceDetailScreenComponents.gallery(
                                context);
                        }

                        return Padding(
                          padding: (section.sectionType == ItemType.ticketRow ||
                                  section.sectionType == ItemType.gallery)
                              ? EdgeInsets.zero
                              : EdgeInsets.symmetric(horizontal: 10),
                          child: child,
                        );
                      }),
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
                        return ExperienceDetailScreenComponents
                            .upComingExperience(item);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
