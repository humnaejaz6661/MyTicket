import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/modules/home/view/home_screen.dart';

class LoginScreenController extends GetxController {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  RxBool isEmailFocused = false.obs;
  RxBool isPasswordFocused = false.obs;
  RxBool isPasswordVisible = true.obs;
  RxBool isChecked = false.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleCheckbox(bool value) {
    isChecked.value = value;
  }

  void login() {
    if (formKey.currentState!.validate()) {
      Get.offAll(() => HomeScreen());
    }
  }
}
