import 'package:get/get.dart';
import 'package:my_ticket/modules/home/model/drawer_model.dart';

class EndDrawerController extends GetxController {
  RxBool isChecked = false.obs;
  final List<CategoryModel> categories = [
    CategoryModel(name: "Mobiles"),
    CategoryModel(name: "Art"),
    CategoryModel(name: "Food"),
    CategoryModel(name: "Sport"),
    CategoryModel(name: "Conference"),
    CategoryModel(name: "Tour"),
    CategoryModel(name: "Workshop"),
    CategoryModel(name: "Other"),
  ];
  final List<String> timeEvent = [
    ('Today'),
    ('Tomorrow'),
    ('This Week'),
    ('Custom'),
  ];
  void toggleCheckbox(bool value) {
    isChecked.value = value;
  }
}
