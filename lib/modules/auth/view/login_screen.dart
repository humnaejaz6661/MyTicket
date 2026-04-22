import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/Utils/customtextfield.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/controller/login_screen_controller.dart';
import 'package:my_ticket/modules/auth/view/signup_user_info_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginScreenController>(
        init: LoginScreenController(),
        builder: (controller) {
          return Appbackground(
              child: Padding(
            padding: EdgeInsets.all(16.0),
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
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
                          height: 35,
                        ),
                        Text(
                          "Welcome Back!👋",
                          style: TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0),
                        ),
                        Row(
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: TextStyle(
                                color: Appcolor.blackColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(SignupUserInfoScreen());
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Sign up",
                                    style: TextStyle(
                                      color: Appcolor.primaryColor,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 14,
                                      letterSpacing: 0,
                                    ),
                                  ),
                                  Container(
                                    height: 2,
                                    width: 47,
                                    color: Appcolor.primaryColor,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ).marginOnly(top: 16, bottom: 25),
                        Form(
                          key: controller.formKey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  "Email",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                              CustomTextField(
                                hintText: "Enter Your Email",
                                // label: "Email",
                                prefixIcon: "assets/icons/email.svg",
                                isFocused: controller.isEmailFocused,
                                controller: controller.emailcontroller,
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
                              Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  "Password",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                              CustomTextField(
                                hintText: "Text Your Password",
                                prefixIcon: "assets/icons/lock.svg",
                                suffixIconColor: Appcolor.primaryColor,
                                isFocused: controller.isPasswordFocused,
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
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Transform.scale(
                                scale: 1.2,
                                child: Obx(() => Checkbox(
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      value: controller.isChecked.value,
                                      activeColor: Appcolor.primaryColor,
                                      side: BorderSide(
                                        color: Appcolor.strokeColor,
                                        width: 1.8,
                                      ),
                                      onChanged: (bool? value) {
                                        if (value != null) {
                                          controller.toggleCheckbox(value);
                                        }
                                      },
                                    )),
                              ),
                            ),
                            // SizedBox(
                            //   width: 10,
                            // ),
                            Text(
                              "Remember Me ",
                              style: TextStyle(
                                color: Appcolor.secondaryColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Spacer(),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Forget Password? ",
                                  style: TextStyle(
                                    color: Appcolor.primaryColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  width: 114,
                                  color: Appcolor.primaryColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * .31,
                        ),
                        // Spacer(),
                        AppButton.primarybUtton(
                          context,
                          foregroundColor: Appcolor.whiteColor,
                          backgroundColor: Appcolor.primaryColor,
                          onTap: () {
                            controller.login();
                          },
                          title: "Login",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ));
        });
  }
}
