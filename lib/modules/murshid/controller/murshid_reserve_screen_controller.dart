import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';

class MurshidReserveScreenController extends GetxController {
  var selectedTourType = RxnString();

  void selectTour(String? value) {
    selectedTourType.value = value;
  }

  void reset() {
    selectedTourType.value = null;
  }

  final List<String> tourTypes = [
    'Muscat City Tour',
    'Nizwa Day Tour',
    'Walking tour of Matrah',
    'Muscat Landmarks Tour',
    'Nizwa & Al Jabal Al Akhdhar',
    'Al Jabal Al Akhdhar Rose Track',
  ];

  final List<String> duration = [
    'City Tour(4-5 Hours)',
    'Full Day Tour(8-10 Hours)',
    'Multiple Day Tours',
  ];

  var selectedDuration = RxnString();

  void selectDuration(String? value) {
    selectedDuration.value = value;
  }

  TextEditingController dobcontroller = TextEditingController();
  TextEditingController timecontroller = TextEditingController();
  RxBool isDobFocused = false.obs;
  RxBool isTimeFocused = false.obs;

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
              onPrimary: Appcolor.whiteColor,
              onSurface: Appcolor.black,
              surface: Appcolor.whiteColor,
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

  final TextEditingController experienceController = TextEditingController();
  RxBool isExperienceFocused = false.obs;

  RxBool isChecked = false.obs;
  void toggleCheckbox(bool value) {
    isChecked.value = value;
    RxList<TicketModel> tickets = <TicketModel>[].obs;
  }
}
