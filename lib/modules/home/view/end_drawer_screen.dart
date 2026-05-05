import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/home/controller/end_drawer_controller.dart';
import 'package:my_ticket/modules/home/view/components/home_screen_components.dart';
import 'package:my_ticket/modules/event/view/event_filter_screen.dart';

class EndDrawerScreen extends StatelessWidget {
  const EndDrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EndDrawerController>(
        init: EndDrawerController(),
        builder: (controller) => SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "Filter",
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                color: Appcolor.secondaryColor),
                          ),
                        ),
                        Text(
                          "Category:",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Appcolor.primaryColor),
                        ),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: controller.categories.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 4,
                            crossAxisSpacing: 4,
                            mainAxisSpacing: 4,
                          ),
                          itemBuilder: (context, index) {
                            return Row(
                              children: [
                                Obx(
                                  () => Checkbox(
                                    value: controller
                                        .categories[index].isChecked.value,
                                    activeColor: Appcolor.primaryColor,
                                    side: BorderSide(
                                      color: Appcolor.strokeColor,
                                      width: 2,
                                    ),
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity.compact,
                                    onChanged: (bool? value) {
                                      if (value != null) {
                                        controller.categories[index].isChecked
                                            .toggle();
                                      }
                                    },
                                  ),
                                ),
                                Text(
                                  controller.categories[index].name,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Appcolor.secondaryColor),
                                ),
                              ],
                            );
                          },
                        ),
                        SizedBox(
                          height: 25,
                        ),
                        Text(
                          "Time & Date",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Appcolor.primaryColor),
                        ),
                        GridView.builder(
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
                        Text(
                          "Location",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Appcolor.primaryColor),
                        ).marginOnly(bottom: 10),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Appcolor.strokeColor, width: 1.5),
                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 26,
                                color: Appcolor.primaryColor,
                              ).marginOnly(right: 10),
                              Text(
                                "New York, USA",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Appcolor.secondaryColor),
                              ),
                              Spacer(),
                              Icon(
                                Icons.chevron_right,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: Get.height * .28,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          //  crossAxisAlignment: CrossAxisAlignment.,
                          children: [
                            Expanded(
                              child: AppButton.primarybUtton(
                                context,
                                backgroundColor: Appcolor.whiteColor,
                                foregroundColor: Appcolor.secondaryColor,
                                borderColor: Appcolor.secondaryColor,
                                onTap: () {
                                  Get.back();
                                },
                                title: "Reset Filter",
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: AppButton.primarybUtton(
                                context,
                                foregroundColor: Appcolor.whiteColor,
                                backgroundColor: Appcolor.primaryColor,
                                onTap: () {
                                  Get.back();
                                },
                                title: "Apply Filter",
                              ),
                            ),
                          ],
                        )
                      ]),
                ),
              ),
            ));
  }
}
