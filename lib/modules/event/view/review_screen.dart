import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/controller/event_screen_controller.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/view/components/review_screen_components.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ReviewScreen extends StatelessWidget {
  ReviewScreen({super.key, required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    double rating = 0;
    return GetBuilder<EventScreenController>(
      builder: (controller) => Appbackground(
        title: "Write a Review",
        showBackButton: true,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              // key: controller.,
              key: controller.formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * .18,
                    child: PageView.builder(
                      onPageChanged: (index) => controller.changePage(index),
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          child: Image.asset(
                            event.image ?? "",
                            fit: BoxFit.fill,
                            width: double.infinity,
                          ),
                        );
                      },
                    ),
                  ).marginOnly(bottom: 10),
                  Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          return AnimatedContainer(
                            duration: Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 2),
                            width:
                                controller.currentPage.value == index ? 24 : 6,
                            height:
                                controller.currentPage.value == index ? 4 : 6,
                            // height: controller.currentPage.value == i ? 6 : 6,
                            //   width: controller.currentPage.value == i ? 34 : 6,

                            decoration: BoxDecoration(
                              color: controller.currentPage.value == index
                                  ? Appcolor.primaryColor
                                  : Appcolor.placeholderColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          );
                        }),
                      )).marginOnly(bottom: 10),
                  Text(
                    event.title ?? "",
                    //maxLines: 2,
                    //overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w900,
                      color: Appcolor.secondaryColor,
                    ),
                  ).marginOnly(bottom: 5),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Rate Your Experinece",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Appcolor.primaryColor),
                        ).marginOnly(bottom: 2),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * .07,
                          child: RatingBar.builder(
                              unratedColor: Appcolor.placeholderColor,
                              itemCount: 5,
                              itemBuilder: (context, index) => Icon(
                                    Icons.star,
                                    color: Appcolor.yellow2,
                                  ),
                              allowHalfRating: true,
                              glow: false,
                              onRatingUpdate: (value) {
                                controller.currentRating.value = value;
                                print(value);
                                rating = value;
                              }),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "Review Title:",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  CustomTextField(
                    hintText: 'Enter Review Title',
                    prefixIcon: null,
                    controller: controller.reviewTitleController,
                    isFocused: controller.isReviewFocused,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Review";
                      }
                      return null;
                    },
                  ),
                  Text(
                    "Name:",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  CustomTextField(
                    hintText: 'Enter your name',
                    prefixIcon: null,
                    controller: controller.nameController,
                    isFocused: controller.isNameFocused,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Name";
                      }
                      return null;
                    },
                  ),
                  Text(
                    "How was you experience:",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  CustomTextField(
                    hintText: 'Tell us',
                    prefixIcon: null,
                    controller: controller.experienceController,
                    minLines: 2,
                    maxLines: 3,
                    isFocused: controller.isExperienceFocused,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter ";
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * .04,
                  ),
                  AppButton.primarybUtton(
                    context,
                    foregroundColor: Appcolor.whiteColor,
                    backgroundColor: Appcolor.primaryColor,
                    onTap: () {
                      controller.saveReview();
                    },
                    title: "Submitt Review",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
