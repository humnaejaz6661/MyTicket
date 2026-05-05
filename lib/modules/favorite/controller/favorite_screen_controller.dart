import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/event_detail_model.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';

import 'package:my_ticket/modules/event/view/event_detail_screen.dart';

class FavoriteScreenController extends GetxController {
  List<EventModel> event = [
    EventModel(
      category: "Comedy",
      image: "assets/images/event_img01.png",
      profile: "assets/images/profile_pic1.png",
      name: "Altanito Salami",
      title: "Azeem Banatwalla Stand up comedy in Muscat",
      date: "July 15-17,2023",
      time: " 12:00 PM-11:00 PM",
      location: "Central Park",
      amount: 49.0,
    ),
    EventModel(
      category: "Festival",
      image: "assets/images/event_img02.png",
      profile: "assets/images/profile_pic2.png",
      name: "Perry Smith",
      title: "AAquafest in Ras Al Hamra Recreation Centre, Muscat",
      date: "July 15-17,2023",
      time: " 12:00 PM-11:00 PM",
      location: "Central Park",
      amount: 49.0,
    ),
    EventModel(
      category: "Tour",
      image: "assets/images/event_img03.png",
      profile: "assets/images/profile_pic1.png",
      name: "Altanito Salami",
      title: "Snow Oman",
      date: "July 15-17,2023",
      time: " 12:00 PM-11:00 PM",
      location: "Central Park",
      amount: 49.0,
    ),
    EventModel(
      category: "Tour",
      image: "assets/images/event_img04.png",
      profile: "assets/images/profile_pic2.png",
      name: "Perry Smith",
      title: "FunZone Amusement Center Oman",
      date: "July 15-17,2023",
      time: " 12:00 PM-11:00 PM",
      location: "Central Park",
      amount: 49.0,
    ),
  ];
  RxList<bool> isFavourite = <bool>[].obs;
  final List<EventModel> upcomingEvent = [
    EventModel(
        image: "assets/images/nizwa_fort.png",
        title: "Nizwa Fort Oman",
        amount: 39,
        dateTime: "3 hours",
        location: "Oman"),
    EventModel(
        image: "assets/images/city_centre.png",
        title: "City Centre Muscat",
        amount: 49,
        dateTime: "2 hours",
        location: "Muscat"),
    EventModel(
        image: "assets/images/river.png",
        title: "Nizwa Fort Oman",
        amount: 39,
        dateTime: "3 hours",
        location: "Oman"),
    EventModel(
        image: "assets/images/light_house.png",
        title: "City Centre Muscat",
        amount: 49,
        dateTime: "2 hours",
        location: "Muscat"),
  ];

  @override
  void onInit() {
    super.onInit();

    isFavourite = List.generate(event.length, (index) => false).obs;
  }

  void toggleFavourite(int index) {
    isFavourite[index] = !isFavourite[index];
    isFavourite.refresh();
  }

  var selectedEventIndex = 0.obs;

  void selectEvent(EventModel eventModel) {
    selectedEventIndex.value = event.indexOf(eventModel);

    Get.to(() => EventDetailScreen(event: eventModel));
  }

  var currentPage = 0.obs;

  void changePage(int index) {
    currentPage.value = index;
  }
}
