import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalInfoScreenController extends GetxController {
  RxBool isEmailFocused = false.obs;
  RxBool isNameFocused = false.obs;
  RxBool isPhoneNoFocused = false.obs;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNoController = TextEditingController();
}
