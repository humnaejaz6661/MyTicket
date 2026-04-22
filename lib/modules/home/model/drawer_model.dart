import 'package:get/get_rx/src/rx_types/rx_types.dart';

class CategoryModel {
  final String name;
  RxBool isChecked = false.obs;

  CategoryModel({required this.name});
}
