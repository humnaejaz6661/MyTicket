import 'package:get/get.dart';

class OnboardingScreenController extends GetxController {
  List<Map<String, String>> pageData = [
    {
      "image": "assets/images/onboarding_image_1.png",
      "title": "Find your Favorite Events Here",
      "description":
          "Book events, tours, and unforgettable experiences all in one place."
    },
    {
      "image": "assets/images/onboarding_image_2.png",
      "title": "Find your Favorite Events Here",
      "description":
          "Book events, tours, and unforgettable experiences all in one place."
    },
  ];
  var currentPage = 0.obs;

  void updatePage(int index) {
    currentPage.value = index;
  }
}
