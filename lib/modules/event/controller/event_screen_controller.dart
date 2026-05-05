import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/event_detail_model.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/model/review_model.dart';
import 'package:my_ticket/modules/event/model/ticket_model.dart';
import 'package:my_ticket/modules/event/view/event_detail_screen.dart';

class EventScreenController extends GetxController {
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

  var sections = <EventDetailModel>[
    EventDetailModel(
        sectionType: ItemType.description,
        // title: "Instant Booking",
        description:
            "After a decade of attempting to speak truth to power in India, Azeem Banatwalla has lost all his friends. He's really just doing this show to find actual humans to talk to, because the alternative is staring at a phone screen."
            "\n\n"
            "With everyone his age is raising kids or battling depression, Azeem's only social interactions are with Gen-Z kids on the internet who call him 'washed', 'cooked' and other household chores. Worryingly, he has learnt what a 'griddy' is. Unfortunately, after this show, so will you."),

    EventDetailModel(
        sectionType: ItemType.bullets,
        title: "Terms & Condition",
        bulletsText: [
          "Age: 18",
          "No photos and Videos allowed during show",
          "tickets non-refundable",
          "free seating by category"
        ]),
    EventDetailModel(sectionType: ItemType.title, title: "Tickets"),
    EventDetailModel(
      sectionType: ItemType.ticketRow,
    ),
    EventDetailModel(
        sectionType: ItemType.bullets,
        title: "Artist Bio",
        bulletsText: [
          "Azeem Banatwalla is one of India's most critically acclaimed stand-up comedians, with four stand-up specials (two on Amazon Prime Video) and tens of millions of views of his YouTube videos",
          "Known for his keen observational humour, sharp writing and satire, he enjoyed a terrific debut run at Melbourne International Comedy Festival in 2024, with 10 sold-out shows.",
          "Azeem also hosts India's most popular football and F1 podcasts – '44Two' and 'The Sidepod'."
        ]),
    EventDetailModel(
        sectionType: ItemType.description,
        title: "Full Description",
        description:
            "Azeem Banatwalla is one of India's most critically acclaimed stand-up comedians, with four stand-up specials (two on Amazon Prime Video) and tens of millions of views of his YouTube videos."
            "\n\n"
            "Known for his keen observational humour, sharp writing and satire, he enjoyed a terrific debut run at Melbourne International Comedy Festival in 2024, with 10 sold-out shows."
            "\n\n"
            "Azeem also hosts India's most popular football and F1 podcasts – '44Two' and 'The Sidepod'.",
        showSeeMore: true),

    EventDetailModel(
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

    EventDetailModel(sectionType: ItemType.reviews),
    EventDetailModel(sectionType: ItemType.ad),
    // EventDetailModel(sectionType: ItemType.list),
  ];

  RxMap<int, bool> expandedMap = <int, bool>{}.obs;

  void toggleSeeMore(int index) {
    expandedMap[index] = !(expandedMap[index] ?? false);
  }

  var selectedIndex = 0.obs;

  var tickets = <TicketModel>[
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
        priceColor: Appcolor.primaryColor),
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
  ].obs;
  //RxList<TicketModel> tickets = <TicketModel>[].obs;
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

  //revieww section ------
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
  RxBool isChecked = false.obs;
  void toggleCheckbox(bool value) {
    isChecked.value = value;
  }
}
