import 'package:get/get.dart';

class LanguageController extends GetxController {
  var selectedIndex = 0.obs;

  final List<Map<String, String>> languages = [
    {'name': 'Use system Language'},
    {'name': 'Arabic'},
    {'name': 'Assamese (India)'},
    {'name': 'Bangla (Bangladesh)'},
    {'name': 'China'},
    {'name': 'Chinese'},
    {'name': 'Dogri'},
    {'name': 'Dutch'},
    {'name': 'English (UK)'},
    {'name': 'English (USA)'},
    {'name': 'Filipino'},
    {'name': 'French'},
    {'name': 'German'},
    {'name': 'Greek'},
    {'name': 'Italian'},
    {'name': 'Japanese'},
    {'name': 'Korean'},
    {'name': 'Urdu'},
  ];
}
