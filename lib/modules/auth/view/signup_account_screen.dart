import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/controller/signup_account_screen_controller.dart';
import 'package:my_ticket/modules/auth/view/login_screen.dart';
import 'package:my_ticket/modules/auth/view/signup_welcome_screen.dart';

class SignupAccountScreen extends StatelessWidget {
  const SignupAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupAccountScreenController>(
        init: SignupAccountScreenController(),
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
                        "Create New Account",
                        style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0),
                      ),
                      Row(
                        children: [
                          Text(
                            "Already have an account? ",
                            style: TextStyle(
                              color: Appcolor.blackColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(LoginScreen());
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Login",
                                  style: TextStyle(
                                    color: Appcolor.primaryColor,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 14,
                                    letterSpacing: 0,
                                  ),
                                ),
                                Container(
                                  height: 2,
                                  width: 36,
                                  color: Appcolor.primaryColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ).marginOnly(top: 16, bottom: 15),
                      Form(
                        key: controller.formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Full Name",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                            CustomTextField(
                              hintText: "Full Name",
                              //label: "Email",
                              prefixIcon: "assets/icons/person.svg",
                              isFocused: controller.isNameFocused,
                              controller: controller.namecontroller,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please Enter Your Name";
                                } else if (value.length < 6) {
                                  return "Name must be 6 characters";
                                }
                                return null;
                              },
                            ),
                            Text(
                              "Email",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                            CustomTextField(
                              hintText: "Enter Your Email",
                              prefixIcon: "assets/icons/email.svg",
                              suffixIconColor: Appcolor.primaryColor,
                              controller: controller.emailcontroller,
                              isFocused: controller.isEmailFocused,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please Enter Email";
                                } else if (!RegExp(r'\S+@\S+.\S+')
                                    .hasMatch(value)) {
                                  return "Please Enter Valid Email";
                                }
                                return null;
                              },
                            ),
                            Text(
                              "Password",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                            CustomTextField(
                              hintText: "Text Your Password",
                              prefixIcon: "assets/icons/lock.svg",
                              suffixIconColor: Appcolor.primaryColor,
                              isFocused: controller.isPasswordFocused,
                              onChanged: controller.checkStrength,
                              controller: controller.passwordcontroller,
                              isObscure: controller.isPasswordVisible,
                              onSufixTap: controller.togglePassword,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please Enter Password";
                                } else if (value.length < 6) {
                                  return "Password must be 6 characters";
                                }
                                return null;
                              },
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Obx(
                              () => Visibility(
                                visible: controller.score.value > 0,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 70,
                                      child: Text(
                                        controller.label.value,
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: controller.strengthColor),
                                      ),
                                    ),
                                    Expanded(
                                      child: SizedBox(
                                        child: Row(
                                          children: List.generate(5, (index) {
                                            bool isFilled =
                                                index < controller.score.value;
                                            return Expanded(
                                              child: Container(
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 3),
                                                height: 4,
                                                // width: 4,
                                                decoration: BoxDecoration(
                                                  color: isFilled
                                                      ? controller.strengthColor
                                                      : Appcolor.strokeColor,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                              ),
                                            );
                                          }),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Text(
                              "Re-Password",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                            CustomTextField(
                              hintText: "Text Your re-enter Password",
                              prefixIcon: "assets/icons/lock.svg",
                              suffixIconColor: Appcolor.primaryColor,
                              isFocused: controller.isrePasswordFocused,
                              controller: controller.repasswordcontroller,
                              isObscure: controller.isrePasswordVisible,
                              onSufixTap: controller.togglerePassword,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please Enter Password";
                                } else if (value.length < 6) {
                                  return "Password must be 6 characters";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Transform.scale(
                            scale: 1.2,
                            child: Obx(() => Checkbox(
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.padded,
                                  value: controller.isChecked.value,
                                  activeColor: Appcolor.primaryColor,
                                  side: const BorderSide(
                                    color: Appcolor.strokeColor,
                                    width: 1,
                                  ),
                                  onChanged: (bool? value) {
                                    if (value != null) {
                                      controller.toggleCheckbox(value);
                                    }
                                  },
                                )),
                          ),
                          SizedBox(
                            width: 280,
                            child: RichText(
                              text: TextSpan(
                                text: "I have read and agree to the  ",
                                style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black),
                                children: [
                                  TextSpan(
                                    text: 'Terms of Service ',
                                    style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Appcolor.primaryColor),
                                  ),
                                  TextSpan(text: " and"),
                                  TextSpan(
                                    text: ' Privacy Policy',
                                    style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Appcolor.primaryColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * .1,
                      ),
                      AppButton.primarybUtton(
                        context,
                        foregroundColor: Appcolor.whiteColor,
                        backgroundColor: Appcolor.primaryColor,
                        onTap: () {
                          //controller.signup();
                          Get.offAll(() => SignupAboardScreen());
                        },
                        title: "Sign Up",
                      ),
                      // SizedBox(
                      //   height: context.height * 0.01,
                      // )
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
