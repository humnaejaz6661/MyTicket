import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/experience/view/experience_screen.dart';
import 'package:my_ticket/modules/home/model/story_model.dart';
import 'package:my_ticket/modules/event/view/event_screen.dart';

import 'package:my_ticket/modules/home/view/home_screen.dart';
import 'package:my_ticket/modules/murshid/view/murshid_screen.dart';
import 'package:my_ticket/modules/home/view/sports_screen.dart';

class HomeScreenController extends GetxController {
  RxInt selectedTimeIndex = (-1).obs;
  final List<StoryModel> stories = [
    StoryModel(image: 'assets/images/story1.png', name: "Story Na..."),
    StoryModel(image: 'assets/images/story2.png', name: "Story Na..."),
    StoryModel(image: 'assets/images/story3.png', name: "Story Na..."),
    StoryModel(image: 'assets/images/story4.png', name: "Story Na..."),
    StoryModel(image: 'assets/images/story5.png', name: "Story Na..."),
    StoryModel(image: 'assets/images/story6.png', name: "Story Na..."),
  ];
  final List<Map<String, dynamic>> categories = [
    {
      "title": "Things To Do",
      "icon": "assets/icons/things_to_do.svg",
      "index": 0,
      "page": HomeScreen(),
    },
    {
      "title": "Event",
      "icon": "assets/icons/calendar_add.svg",
      "index": 1,
      "page": EventScreen(),
    },
    {
      "title": "Experience",
      "icon": "assets/icons/experience.svg",
      "index": 2,
      "page": ExperienceScreen(),
    },
    {
      "title": "Sports",
      "icon": "assets/icons/football.svg",
      "index": 3,
      "page": SportsScreen(),
    },
    {
      "title": "Murshid",
      "icon": "assets/icons/murshid.svg",
      "index": 4,
      "page": MurshidScreen()
    },
  ];
  final List<String> timeEvent = [
    ('Today'),
    ('Tomorrow'),
    ('This Week'),
    ('Custom'),
  ];

  List<EventModel> events = [
    EventModel(
        image: "assets/images/event_image.png",
        title: "Going to a Rock Concert",
        amount: 30.00,
        dateTime: "THU 26 May, 09:00 -FRI May, 10:00",
        category: "Dance"),
    EventModel(
        image: "assets/images/event_image.png",
        title: "Friend Rock Concert",
        amount: 20.00,
        dateTime: "THU 26 May, 09:00 -FRI May, 10:00",
        category: "Party"),
  ];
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
  final List<String> attendeeImages = [
    'assets/images/image1.png',
    'assets/images/image2.png',
    'assets/images/image3.png',
    'assets/images/image4.png',
  ];
  final List<EventModel> recommendedEvent = [
    EventModel(
        image: "assets/images/jebel_akhtar.png",
        title: "Jebel Akhdar",
        amount: 30,
        dateTime: "July 15-17, 2023",
        location: "Oman"),
    EventModel(
        image: "assets/images/jetski.png",
        title: "Jetski Daymaniyat Island Trip - Daymaniyat",
        amount: 40,
        dateTime: "July 15-17, 2023",
        location: "Daymaniyat coast water sports"),
    EventModel(
        image: "assets/images/summer_music.png",
        title: "Summer Music Festival",
        amount: 0,
        dateTime: "July 15-17, 2023",
        location: "Central Park"),
    EventModel(
        image: "assets/images/dance_party.png",
        title: "Dance party at the top of the town - 2022",
        amount: 60,
        dateTime: "July 15-17, 2023",
        location: "Central Park"),
  ];
  int currentIndex = 0;
  void changeIndex(int index) {
    currentIndex = index;
    update();
  }
}
