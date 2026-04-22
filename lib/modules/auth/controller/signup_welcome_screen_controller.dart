import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/auth/view/login_screen.dart';

class SignupWelcomeScreenController extends GetxController {
  void goToLogin() {
    Get.offAll(() => LoginScreen());
  }

  void onBackPressed() {
    Get.dialog(
      barrierDismissible: false,
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        titlePadding: EdgeInsets.fromLTRB(24, 24, 24, 8),
        contentPadding: EdgeInsets.fromLTRB(24, 8, 24, 0),
        actionsPadding: EdgeInsets.fromLTRB(16, 0, 16, 12),
        title: const Text(
          "Want to Close App? ⚠️",
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        content: const Text(
          "Your data will be lost. If you want to continue, please click on Login to proceed.",
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              "Cancel",
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              goToLogin();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Appcolor.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
            ),
            child: const Text(
              "Login",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
