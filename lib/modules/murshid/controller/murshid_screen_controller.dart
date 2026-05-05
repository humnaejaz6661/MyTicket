import 'package:get/get.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/model/review_model.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';

import 'package:my_ticket/modules/murshid/model/murshid_detail_model.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';

class MurshidScreenController extends GetxController {
  var guide = <MurshidScreenModel>[
    MurshidScreenModel(
      image: "assets/images/abdulmalik.png",
      name: "Abdulmalik",
      location: "Muscat, Oman",
      languages: ["Arabic", "English", "Spanish"],
      price: 38,
      tourists: 4,
    ),
    MurshidScreenModel(
      image: "assets/images/yusuf.png",
      name: "Yusuf",
      location: "Muscat, Oman",
      languages: ["English", "Arabic"],
      price: 38,
      tourists: 4,
    ),
    MurshidScreenModel(
      image: "assets/images/ahmed.png",
      name: "Ahmed Al rasbi",
      location: "Muscat, Oman",
      languages: ["Arabic", "English", "Italian"],
      price: 38,
      tourists: 4,
    ),
    MurshidScreenModel(
      image: "assets/images/majid.png",
      name: "Majid Alhussaini",
      location: "Muscat, Oman",
      languages: ["English"],
      price: 38,
      tourists: 4,
    ),
    MurshidScreenModel(
      image: "assets/images/salim.png",
      name: "Salim Almazrooei",
      location: "Muscat, Oman",
      languages: ["Arabic", "English"],
      price: 38,
      tourists: 4,
    ),
    MurshidScreenModel(
      image: "assets/images/ahmed_salim.png",
      name: "Ahmed Salim Al Dhuhli",
      location: "Muscat, Oman",
      languages: ["English", "Arabic", "German"],
      price: 38,
      tourists: 4,
    ),
  ].obs;

  var sections = <MurshidDetailModel>[
    MurshidDetailModel(
        sectionType: ItemType.description,
        title: "About Murshid",
        showSeeMore: true,
        description:
            "I have been working in the field of tour guiding since 2010, with a passion for exploring and sharing the rich cultural heritage of Oman. I hold a license from the Ministry of Tourism, and I am certified in various specialized courses, including Mountain Guide and Desert Guide certifications, among others. In addition to my professional qualifications, I am an avid enthusiast of outdoor sports and enjoy experiencing the natural landscapes through activities like hiking and desert expeditions. My love for Omani culture, traditions, and customs drives me to deliver authentic and immersive experiences for visitors, helping them connect with the beauty and history of this incredible country."),
    MurshidDetailModel(
        sectionType: ItemType.bullets,
        title: "What's Included",
        bulletsText: [
          "Meal",
          "Safety Tools",
          "First Aid",
          "Transportation",
          "Snacks"
        ]),
    MurshidDetailModel(sectionType: ItemType.title, title: "Tours Provided by"),
  ];
  RxMap<int, bool> expandedMap = <int, bool>{}.obs;

  void toggleSeeMore(int index) {
    expandedMap[index] = !(expandedMap[index] ?? false);
    expandedMap.refresh();
  }

  var tours = <MurshidScreenModel>[
    MurshidScreenModel(
        name: "Muscat City Tour",
        image: "assets/images/guided_city_tour_1.png",
        type: "Private Tour",
        hours: 4,
        location: "Oman",
        audience: "For all",
        price: 48,
        tourists: 4),
    MurshidScreenModel(
        name: "Nizwa Day Tour",
        image: "assets/images/guided_city_tour_2.png",
        type: "Private Tour",
        hours: 8,
        location: "Oman",
        audience: "For all",
        price: 48,
        tourists: 4),
  ];
  RxList<bool> isFavourite = <bool>[].obs;
  @override
  void onInit() {
    super.onInit();

    isFavourite = List.generate(tours.length, (index) => false).obs;
  }

  void toggleFavourite(int index) {
    isFavourite[index] = !isFavourite[index];
    isFavourite.refresh();
  }

  var currentPage = 0.obs;

  void changePage(int index) {
    currentPage.value = index;
  }

  var selectedEventIndex = 0.obs;
  void selectEvent(MurshidScreenModel eventModel) {
    selectedEventIndex.value = tours.indexOf(eventModel);
  }

  var tourDetailSections = <MurshidDetailModel>[
    MurshidDetailModel(
      sectionType: ItemType.description,
      title: "About",
      description:
          "Discover the main attraction of Wadi Shab, a magical waterfall within a cave, during this full-day tour. Take a 40-minute hike to reach the destination, where you can also dive into a couple of pools. Marvel at the Bimmah Sinkhole on the way back."
          "Discover the main attractionof Wadi Shab, a magical waterfall within a cave, during this full-day tour. Take a 40-minute hike to reach the destination, where you can also dive into a couple of pools. Marvel at the Bimmah Sinkhole on the way back.",
    ),
    MurshidDetailModel(
      sectionType: ItemType.bulletsWithNote,
      title: "Departure Details",
      titleIcon: "assets/icons/house_icon.svg",
      bulletsText: ["Hotel Pick-up"],
      note: "Note",
      notetext: "Make sure to be fully energized and excited!!",
    ),
    MurshidDetailModel(
      sectionType: ItemType.bulletsWithNote,
      title: "Return Details",
      titleIcon: "assets/icons/house_icon.svg",
      bulletsText: ["Hotel Drop-off"],
      note: "Note",
      notetext:
          "The tour will be too fun that you will not want it to come to an end!",
    ),
    MurshidDetailModel(
      sectionType: ItemType.bullets,
      title: "What to Bring",
      bulletsText: [
        "Dress code in the grand mosque",
        "Pants & t-shirt/shirt for men👖👕",
        "Pants/skirt, long-sleeve shirt & head scarf for women\n 👖👘🧣",
      ],
    ),
    MurshidDetailModel(
      sectionType: ItemType.bullets,
      title: "What's Included",
      bulletsText: [
        "Transportation",
        "Snacks",
        "Safety Tools",
        "First Aid",
      ],
    ),
    MurshidDetailModel(sectionType: ItemType.reviews),
    MurshidDetailModel(sectionType: ItemType.ad),
  ];
  var overallRating = 4.5.obs;
  var totalReviews = 578.obs;
  RxBool isReviewFocused = false.obs;
  RxBool isNameFocused = false.obs;
  RxBool isExperienceFocused = false.obs;
  RxList<ReviewModel> reviews = <ReviewModel>[
    ReviewModel(
      name: "Nathan",
      date: "July 28, 2023",
      avatarUrl: "assets/images/review_profile.png",
      rating: 4.8,
      comment:
          "I needed a fast, efficient laptop for on the go use. Battery life is amazing. Build quality is fantastic. Perfect fit for my needs.",
    ),
    ReviewModel(
      name: "Sarah",
      date: "August 3, 2023",
      avatarUrl: "assets/images/review_profile.png",
      rating: 4.8,
      comment:
          "I needed a fast, efficient laptop for on the go use. Battery life is amazing. Build quality is fantastic. Perfect fit for my needs.",
    ),
  ].obs;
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
}
