import 'dart:async';

import 'package:get/get.dart';
import 'package:my_ticket/modules/home/view/home_screen.dart';

class StoryViewController extends GetxController {
  var progress = 0.0.obs;
  Timer? timer;
  final int storyDuration = 5000;
  final int tick = 50;

  void onInit() {
    timer?.cancel();
    super.onInit();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    progress.value = 0.0;
    timer = Timer.periodic(Duration(milliseconds: tick), (timer) {
      progress.value += tick / storyDuration;
      if (progress.value >= 1.0) {
        progress.value = 1.0;
        timer.cancel();
        Get.delete<StoryViewController>();
        Get.to(() => HomeScreen());
      }
    });
  }

  void pause() => timer?.cancel();

  void resume() => startTimer();

  void onClose() {
    timer?.cancel();

    super.onClose();
  }
}
