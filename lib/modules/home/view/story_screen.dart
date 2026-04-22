// import 'package:flutter/material.dart';

// class StoryView extends StatelessWidget {
//   const StoryView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Container(
//             height: MediaQuery.of(context).size.height * .8,
//             width: MediaQuery.of(context).size.width,
//             child: ClipRRect(
//               child: Image.asset(
//                 "assets/images/yatch.png",
//                 fit: BoxFit.fill,
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/home/controller/story_screen_controller.dart';

class StoryView extends StatelessWidget {
  const StoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoryViewController>(
        init: StoryViewController(),
        builder: (controller) {
          return Scaffold(
            backgroundColor: Appcolor.whiteColor,
            body: GestureDetector(
              onLongPressStart: (_) => controller.pause(),
              onLongPressEnd: (_) => controller.resume(),
              child: Column(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height * 0.8,
                    width: MediaQuery.of(context).size.width,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              "assets/images/yatch.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                              top: 50,
                              left: 20,
                              right: 20,
                              child: Obx(
                                () => LinearProgressIndicator(
                                  value: controller.progress.value,
                                  minHeight: 6,
                                  backgroundColor: Appcolor.placeholderColor,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Appcolor.primaryColor),
                                ),
                              )),
                          Positioned(
                            top: 70,
                            left: 20,
                            child: GestureDetector(
                              onTap: () => Get.back(),
                              child: Icon(
                                Icons.close,
                                color: Appcolor.blackColor,
                                size: 18,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 70,
                            right: 20,
                            child: SvgPicture.asset(
                              'assets/images/myticket_logo.svg',
                              height: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Sports Event",
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Appcolor.secondaryColor))
                            .marginOnly(top: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "JEDDAH YACHT CLUB",
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: Appcolor.primaryColor),
                            ),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  fixedSize: Size(100, 20),
                                  backgroundColor: Appcolor.primaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5))),
                              child: Text("Book Now",
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      color: Appcolor.whiteColor)),
                            ),
                          ],
                        ),
                        Text(
                          "1.5 hour try dinghy sailing at Jeddah Yacht Club Academy. This is a great introduction to sailing in our dinghies. Instructors will show you the basics of sailing including using the mainsheet steering and turning around.",
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Appcolor.secondaryColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
