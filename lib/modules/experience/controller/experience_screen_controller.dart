import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/review_model.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';
import 'package:my_ticket/modules/experience/model/experience_detail_model.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';
import 'package:my_ticket/modules/experience/view/experience_detail_screen.dart';

class ExperienceScreenController extends GetxController {
  List<ExperienceScreenModel> experience = [
    ExperienceScreenModel(
      category: "Tour",
      image: "assets/images/city_centre_muscat.png",
      profile: "assets/images/profile_pic1.png",
      name: "Altanito Salami",
      title: "City Centre Muscat",
      date: "July 15-17,2023",
      time: " 3 hours",
      location: "Downtown",
      amount: 49.0,
    ),
    ExperienceScreenModel(
      category: "Dance",
      image: "assets/images/friends_forever_party.png",
      profile: "assets/images/profile_pic2.png",
      name: "Perry Smith",
      title: "Friend Frorever Party",
      date: "July 15-17,2023",
      time: " 3 hours",
      location: "Downtown",
      amount: 49.0,
    ),
    ExperienceScreenModel(
      category: "Party",
      image: "assets/images/guided_city_tour_1.png",
      profile: "assets/images/profile_pic1.png",
      name: "Altanito Salami",
      title: "Guided City Tour",
      date: "July 15-17,2023",
      time: " 3 hours",
      location: "Downtown",
      amount: 49.0,
    ),
    ExperienceScreenModel(
      category: "Dance",
      image: "assets/images/guided_city_tour_2.png",
      profile: "assets/images/profile_pic2.png",
      name: "Perry Smith",
      title: "Guided City Tour",
      date: "July 15-17,2023",
      time: " 3 hours",
      location: "Downtown",
      amount: 49.0,
    ),
  ];
  RxList<bool> isFavourite = <bool>[].obs;
  final List<ExperienceScreenModel> upcomingEvent = [
    ExperienceScreenModel(
        image: "assets/images/nizwa_fort.png",
        title: "Nizwa Fort Oman",
        amount: 39,
        dateTime: "3 hours",
        location: "Oman"),
    ExperienceScreenModel(
        image: "assets/images/city_centre.png",
        title: "City Centre Muscat",
        amount: 49,
        dateTime: "2 hours",
        location: "Muscat"),
    ExperienceScreenModel(
        image: "assets/images/river.png",
        title: "Nizwa Fort Oman",
        amount: 39,
        dateTime: "3 hours",
        location: "Oman"),
    ExperienceScreenModel(
        image: "assets/images/light_house.png",
        title: "City Centre Muscat",
        amount: 49,
        dateTime: "2 hours",
        location: "Muscat"),
  ];

  @override
  void onInit() {
    super.onInit();

    isFavourite = List.generate(experience.length, (index) => false).obs;
    tickets.assignAll([
      TicketModel(
        title: "Free Ticket",
        description: "Limited admission to select stages and areas",
        includes: [
          "Access to select stages",
          "Entry to general public",
          "No access to premium",
        ],
        price: "\$0",
        backgroundColor: Appcolor.whiteparrot,
        titleColor: Appcolor.parrot,
        priceColor: Appcolor.parrot,
      ),
      TicketModel(
        title: "Standard Ticket",
        description: "General admission to all main stages and areas",
        includes: [
          "Access to all main stages",
          "Food and drink vendors",
          "General admission areas",
        ],
        price: "\$49",
        backgroundColor: Appcolor.selectedBackground,
        titleColor: Appcolor.primaryColor,
        priceColor: Appcolor.primaryColor,
      ),
      TicketModel(
        title: "VIP Ticket",
        description: "Premium experience with exclusive benefits",
        includes: [
          "VIP lounge access",
          "Premium viewing areas",
          "Complimentary drinks",
        ],
        price: "\$149",
        backgroundColor: Appcolor.whiteyellow,
        titleColor: Appcolor.darkyellow,
        priceColor: Appcolor.darkyellow,
      ),
      TicketModel(
        title: "Early Bird Ticket",
        description: "Limited availability at a special price",
        includes: [
          "Access to all main stages",
          "Food and drink vendors",
          "General admission areas",
        ],
        price: "\$39",
        backgroundColor: Appcolor.whiteblue,
        titleColor: Appcolor.blue,
        priceColor: Appcolor.blue,
      ),
    ]);
  }

  void toggleFavourite(int index) {
    isFavourite[index] = !isFavourite[index];
    isFavourite.refresh();
  }

  var selectedEventIndex = 0.obs;

  var selectedEvents = ExperienceScreenModel(image: "", title: "").obs;
  void selectEvent(ExperienceScreenModel experienceModel) {
    selectedEvents.value = experienceModel;
    selectedEventIndex.value = experience.indexOf(experienceModel);

    Get.to(() => ExperienceDetailScreen(experience: experienceModel));
  }

  var currentPage = 0.obs;

  void changePage(int index) {
    currentPage.value = index;
  }

  var sections = <ExperienceDetailModel>[
    ExperienceDetailModel(
        sectionType: ItemType.description,
        // title: "Instant Booking",
        description:
            "Discover the main attraction of Wadi Shab, a magical waterfall within a cave, during this full-day tour. Take a 40-minute hike to reach the destination, where you can also dive into a couple of pools. Marvel at the Bimmah Sinkhole on the way back."
            "\n\n"
            "Discover the main attraction of Wadi Shab, a magical waterfall within a cave, during this full-day tour. Take a 40-minute hike to reach the destination, where you can also dive into a couple of pools. Marvel at the Bimmah Sinkhole on the way back."),

    ExperienceDetailModel(
        sectionType: ItemType.bullets,
        title: "Terms & Condition",
        bulletsText: [
          "Age: 18",
          "No photos and Videos allowed during show",
          "tickets non-refundable",
          "free seating by category"
        ]),
    ExperienceDetailModel(sectionType: ItemType.title, title: "Tickets"),
    ExperienceDetailModel(
      sectionType: ItemType.ticketRow,
    ),
    ExperienceDetailModel(sectionType: ItemType.title, title: "Gallery"),
    ExperienceDetailModel(
      sectionType: ItemType.gallery,
    ),

    ExperienceDetailModel(
        sectionType: ItemType.bullets,
        title: "Highlights",
        bulletsText: [
          "Discover the impressive natural scenery of Wadi Shab and the Bimmah Sinkhole",
          "Take a 40-minute hike through the canyon and swim at the waterfall",
          "Enjoy a small-group tour with an passionate and experienced guide",
          "Try a delicious Omani tea at a local coffee shop along the way",
          "Benefit from comfortable return transfers to and from Muscat"
        ]),
    ExperienceDetailModel(
        sectionType: ItemType.description,
        title: "Full Description",
        description:
            "Discover the incredible oasis of Wadi Shab - one of the last places in Oman where you can chill in fresh blue water surrounded by mountains. Enjoy a rewarding full-day experience as you explore this spectacular waterfall in a cave."
            "\n\n"
            "Start the tour with pick up from your hotel in Muscat. Hop into an air-conditioned vehicle and set off on a 2-hour scenic drive through the otherworldly landscapes of Oman. Along the route, stop at a local coffee shop to try an energizing Omani tea."
            "\n\n"
            "When you arrive at your destination, hidden away in the canyon of the dry river Wadi-Shab, take a very quick boat ride to the other side of the bank. From here, embark on your 40-minute hike"
            "\n\n"
            "During the walk, experience the awesome power of nature which has forged the rock formations of this impressive canyon.",
        showSeeMore: true),

    ExperienceDetailModel(
        sectionType: ItemType.checkbox,
        title: "Includes",
        includes: {
          "Lunch(except during the month of Ramadan)": true,
          "Bottled water": true,
          "Air-conditioned vehicle": true,
          "Snacks": true,
          "Waterproof bag for phone(on request)": true,
          "Tips": false,
          "WI-FI": false,
        }),

    ExperienceDetailModel(sectionType: ItemType.reviews),
    ExperienceDetailModel(sectionType: ItemType.ad),
    // EventDetailModel(sectionType: ItemType.list),
  ];

  RxMap<int, bool> expandedMap = <int, bool>{}.obs;

  void toggleSeeMore(int index) {
    expandedMap[index] = !(expandedMap[index] ?? false);
  }

  var selectedIndex = 0.obs;

  // var tickets = <TicketModel>[
  //   TicketModel(
  //     title: "Free Ticket",
  //     description: "Limited admission to select stages and areas",
  //     includes: [
  //       "Access to select stages",
  //       "Entry to general public",
  //       "No access to premium",
  //     ],
  //     price: "\$0",
  //     backgroundColor: Appcolor.whiteparrot,
  //     titleColor: Appcolor.parrot,
  //     priceColor: Appcolor.parrot,
  //   ),
  //   TicketModel(
  //       title: "Standard Ticket",
  //       description: "General admission to all main stages and areas",
  //       includes: [
  //         "Access to all main stages",
  //         "Food and drink vendors",
  //         "General admission areas",
  //       ],
  //       price: "\$49",
  //       backgroundColor: Appcolor.selectedBackground,
  //       titleColor: Appcolor.primaryColor,
  //       priceColor: Appcolor.primaryColor),
  //   TicketModel(
  //     title: "VIP Ticket",
  //     description: "Premium experience with exclusive benefits",
  //     includes: [
  //       "VIP lounge access",
  //       "Premium viewing areas",
  //       "Complimentary drinks",
  //     ],
  //     price: "\$149",
  //     backgroundColor: Appcolor.whiteyellow,
  //     titleColor: Appcolor.darkyellow,
  //     priceColor: Appcolor.darkyellow,
  //   ),
  //   TicketModel(
  //     title: "Early Bird Ticket",
  //     description: "Limited availability at a special price",
  //     includes: [
  //       "Access to all main stages",
  //       "Food and drink vendors",
  //       "General admission areas",
  //     ],
  //     price: "\$39",
  //     backgroundColor: Appcolor.whiteblue,
  //     titleColor: Appcolor.blue,
  //     priceColor: Appcolor.blue,
  //   ),
  // ].obs;
  RxList<TicketModel> tickets = <TicketModel>[].obs;
// reviewmodel-------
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

  var overallRating = 4.5.obs;
  var totalReviews = 578.obs;
  RxBool isReviewFocused = false.obs;
  RxBool isNameFocused = false.obs;
  RxBool isExperienceFocused = false.obs;

  final TextEditingController reviewTitleController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();

  var currentRating = 0.0.obs;
  final _formKey = GlobalKey<FormState>();
  GlobalKey<FormState> get formKey => _formKey;

  void saveReview() {
    if (_formKey.currentState!.validate()) {
      if (currentRating.value == 0.0) {
        Get.snackbar("Error", "Please select a rating",
            snackPosition: SnackPosition.BOTTOM);
        return;
      }
      reviews.add(
        ReviewModel(
          name: nameController.text.trim(),
          comment: experienceController.text.trim(),
          rating: currentRating.value,
          date: DateTime.now().toString().substring(0, 10),
          avatarUrl: "assets/images/review_profile.png",
        ),
      );
      totalReviews.value += 1;

      reviewTitleController.clear();
      nameController.clear();
      experienceController.clear();
      currentRating.value = 0.0;

      Get.back();
      Get.snackbar("Success", "Review submitted!",
          snackPosition: SnackPosition.BOTTOM);
    }
    // void saveReview() {
    //   if (_formKey.currentState!.validate()) {
    //     addReview(
    //       name: nameController.text,
    //       comment: experienceController.text,
    //       rating: rating,
    //     );
    //     Get.back();
    //   }
    // }
  }

  TextEditingController datecontroller = TextEditingController();
  RxBool isdateFocused = false.obs;
  TextEditingController timecontroller = TextEditingController();
  RxBool istimeFocused = false.obs;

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
      datecontroller.text = '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/'
          '${picked.year}';
      update();
    }
  }

  RxBool isChecked = false.obs;
  void toggleCheckbox(bool value) {
    isChecked.value = value;
  }

  void incrementTicket(int index) {
    tickets[index].quantity++;
    tickets.refresh();
  }

  void decrementTicket(int index) {
    if (tickets[index].quantity > 0) {
      tickets[index].quantity--;
      tickets.refresh();
    }
  }

  List<TicketModel> get selectedTickets =>
      tickets.where((t) => t.quantity > 0).toList();
  double get subTotal =>
      tickets.fold(0, (sum, t) => sum + (t.priceValue * t.quantity));

  double get servicefee => selectedTickets.isEmpty ? 0 : 15;
  double get tax => selectedTickets.isEmpty ? 0 : 12;
  double get grandtotal => subTotal + servicefee + tax;
  int get totalQty => tickets.fold(0, (sum, t) => sum + t.quantity);
}
