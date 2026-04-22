import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/view/signup_welcome_screen.dart';

class SignupAccountScreenController extends GetxController {
  final formKey = GlobalKey<FormState>();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController repasswordcontroller = TextEditingController();
  RxBool isNameFocused = false.obs;
  RxBool isEmailFocused = false.obs;
  RxBool isPasswordFocused = false.obs;
  RxBool isPasswordVisible = true.obs;
  RxBool isrePasswordFocused = false.obs;
  RxBool isrePasswordVisible = true.obs;
  RxBool isChecked = false.obs;
  var password = '';
  var score = 0.obs;
  RxString label = ''.obs;

  void checkStrength(String val) {
    password = val;
    int scoree = 0;
    if (val.length >= 6) scoree++;
    if (val.length >= 8) scoree++;
    if (val.contains(RegExp(r'[A-Z]'))) scoree++;
    if (val.contains(RegExp(r'[a-z]'))) scoree++;
    if (val.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=\[\]\\\/~`]')) &&
        val.contains(RegExp(r'[A-Za-z0-9]'))) scoree++;
    score.value = scoree;
    label.value =
        ['', 'Very Weak', 'Weak', 'Medium', 'Strong', 'Very Strong'][scoree];
    update();
  }

  Color get strengthColor {
    switch (score.value) {
      case 1:
        return Appcolor.redColor;
      case 2:
        return Colors.orange;
      case 3:
        return Appcolor.yellowColor;
      case 4:
        return Colors.lightGreen;
      case 5:
        return Appcolor.sucessColor;
      default:
        return Colors.transparent;
    }
  }

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void togglerePassword() {
    isrePasswordVisible.value = !isrePasswordVisible.value;
  }

  void toggleCheckbox(bool value) {
    isChecked.value = value;
  }

  void signup() {
    if (formKey.currentState!.validate()) {
      if (passwordcontroller.text == repasswordcontroller.text) {
        Get.offAll(() => SignupAboardScreen());
      } else {
        Get.snackbar(
          "Error",
          "Passwords do not match",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }
}
