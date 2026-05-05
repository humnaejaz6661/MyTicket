import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';

class TourReserveScreenController extends GetxController {
  TextEditingController dobcontroller = TextEditingController();
  TextEditingController timecontroller = TextEditingController();
  RxBool istimeFocused = false.obs;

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

  void pickTime(BuildContext context) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Appcolor.primaryColor,
              onPrimary: Appcolor.whiteColor,
              onSurface: Appcolor.black,
              surface: Appcolor.whiteColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Appcolor.primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final hour = picked.hourOfPeriod.toString().padLeft(2, '0');
      final minute = picked.minute.toString().padLeft(2, '0');
      final period = picked.period == DayPeriod.am ? 'AM' : 'PM';

      timecontroller.text = '$hour:$minute $period';
      update();
    }
  }

  var isDropdownOpen = false.obs;

  void toggleDropdown() {
    isDropdownOpen.value = !isDropdownOpen.value;
  }

  var selectedLanguage = Rxn<String>();

  void selectLanguage(String? value) {
    selectedLanguage.value = value;
  }

  var touristCount = 1.obs;

  final TextEditingController experienceController = TextEditingController();
  RxBool isExperienceFocused = false.obs;

  void incrementTourist() => touristCount.value++;
  void decrementTourist() {
    if (touristCount.value > 1) touristCount.value--;
  }

  RxBool isChecked = false.obs;
  void toggleCheckbox(bool value) {
    isChecked.value = value;
    RxList<TicketModel> tickets = <TicketModel>[].obs;
  }
}
