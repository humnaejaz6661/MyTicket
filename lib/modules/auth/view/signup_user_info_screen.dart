import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/controller/signup_user_info_screen_controller.dart';

class SignupUserInfoScreen extends StatelessWidget {
  const SignupUserInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupUserInfoScreenController>(
        init: SignupUserInfoScreenController(),
        builder: (controller) {
          return Appbackground(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: SvgPicture.asset(
                          'assets/images/myticket_logo.svg',
                          height: 50,
                        ),
                      ),
                      SizedBox(
                        height: 50,
                      ),
                      Text(
                        "Let’s get to know you😊",
                        style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0),
                      ),
                      Text(
                        "We are personalizing your experience to match your vibe. The more we know, better we can style you.",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        "Date of Birth",
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      GestureDetector(
                        onTap: () => controller.pickDate(context),
                        child: CustomTextField(
                          hintText: "Date of Birth",
                          isFocused: controller.isDobFocused,
                          controller: controller.dobcontroller,
                          readOnly: true,
                          prefixIcon: 'assets/icons/birthday.svg',
                          suffixIcon: 'assets/icons/calendar.svg',
                          onTap: () => controller.pickDate(context),
                          onSufixTap: () => controller.pickDate(context),
                        ).marginOnly(bottom: 10),
                      ),
                      Text(
                        "Gender:",
                        style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0),
                      ),
                      // SizedBox(
                      //   height: MediaQuery.of(context).size.height * .38,
                      // ),
                      SizedBox(height: 10),
                      Obx(() => Row(
                            children: controller.genderList.map((gender) {
                              final isSelected =
                                  controller.selectedGender.value == gender;
                              return Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  child: GestureDetector(
                                    onTap: () =>
                                        controller.selectGender(gender),
                                    child: AnimatedContainer(
                                      duration: Duration(milliseconds: 200),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Appcolor.primaryColor
                                            : Appcolor.strokeColor,
                                        border: Border.all(
                                          color: isSelected
                                              ? Appcolor.primaryColor
                                              : Appcolor.strokeColor,
                                          width: 1.5,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Center(
                                        child: Text(
                                          gender,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: isSelected
                                                ? Colors.white
                                                : Appcolor.blackColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          )),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * .35,
                      ),

                      AppButton.primarybUtton(
                        context,
                        foregroundColor: Appcolor.whiteColor,
                        borderColor: Appcolor.selectedBackground,
                        backgroundColor: controller.isFormValid
                            ? Appcolor.primaryColor
                            : Appcolor.primaryColor.withOpacity(0.4),
                        onTap: () {
                          controller.isformValid();
                        },
                        title: "Next",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
