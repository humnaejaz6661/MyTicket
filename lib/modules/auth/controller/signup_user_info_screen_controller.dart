import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/view/signup_account_screen.dart';

class SignupUserInfoScreenController extends GetxController {
  TextEditingController dobcontroller = TextEditingController();
  RxBool isDobFocused = false.obs;

  void pickDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      //initialDate: DateTime(2015),
      firstDate: DateTime(2000),
      lastDate: DateTime(2015),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Appcolor.primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
              surface: Colors.white,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Appcolor.primaryColor,
              ),
            ),
            dialogTheme: DialogThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      dobcontroller.text = '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/'
          '${picked.year}';
      update();
    }
  }

  final genderList = ['Male', 'Female', 'Other'];

  var selectedGender = ''.obs;

  void selectGender(String gender) {
    selectedGender.value = gender;
    // update();
  }

  bool get isFormValid =>
      dobcontroller.text.isNotEmpty && selectedGender.value.isNotEmpty;

  void isformValid() {
    if (isFormValid) {
      Get.to(() => SignupAccountScreen());
    }
  }

  void onClose() {
    dobcontroller.dispose();
    super.onClose();
  }
}
