import 'package:get/get.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';

class EventFilterScreenController extends GetxController {
  RxInt selectedIndex = (-1).obs;
  final List<EventModel> Events = [
    EventModel(
        area: "Zone",
        image: "assets/images/event_img1.png",
        title: "Sultan Qaboos Grand Mosque",
        location: "Sultan Qaboos St, Muscat 113 Oman",
        rating: 4.5,
        reviewCount: 578),
    EventModel(
        area: "Zone",
        image: "assets/images/event_img2.png",
        title: "Royal Opera House",
        location: "Sultan Qaboos St, Muscat 113 Oman",
        rating: 4.5,
        reviewCount: 578),
    EventModel(
      image: "assets/images/event_img3.png",
      title: "Add your business here",
    ),
    EventModel(
        area: "Salalah",
        image: "assets/images/event_img4.png",
        title: "Wadi Darbat",
        location: "Sultan Qaboos St, Muscat 113 Oman",
        rating: 4.5,
        reviewCount: 578),
  ];
}
