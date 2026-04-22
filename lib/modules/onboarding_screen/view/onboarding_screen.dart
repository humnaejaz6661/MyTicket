import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/modules/auth/view/choose_login_signup_screen.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/onboarding_screen/view/components/onboarding_screen_components.dart';
import 'package:my_ticket/modules/onboarding_screen/controller/onboarding_screen_controller.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  // final PageController pageController = PageController(
  //   viewportFraction: 0.9,   );

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingScreenController>(
        init: OnboardingScreenController(),
        builder: (controller) {
          return Scaffold(
            body: Column(
              children: [
                Expanded(
                    child: PageView.builder(
                        onPageChanged: (index) {
                          controller.updatePage(index);
                        },
                        // controller: pageController,
                        itemCount: controller.pageData.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 0),
                            child: OnboardingComponents.textImageWidget(
                                context,
                                controller.pageData[index]['image']!,
                                controller.pageData[index]['title']!,
                                controller.pageData[index]['description']!),
                          );
                        })),
                Obx(
                  () => Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.pageData.length,
                        (i) => AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          height: controller.currentPage.value == i ? 6 : 6,
                          width: controller.currentPage.value == i ? 34 : 6,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: controller.currentPage.value == i
                                ? Appcolor.primaryColor
                                : Appcolor.placeholderColor,
                          ),
                          curve: Curves.easeInOut,
                        ).marginOnly(right: 4, top: 10, bottom: 40),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 14, right: 14, bottom: 16),
                  child: AppButton.primarybUtton(
                    context,
                    foregroundColor: Appcolor.whiteColor,
                    backgroundColor: Appcolor.primaryColor,
                    onTap: () {
                      Get.off(() => ChooseLoginSignup());
                    },
                    title: "Get Started",
                  ),
                ),
              ],
            ),
          );
        });
  }
}
