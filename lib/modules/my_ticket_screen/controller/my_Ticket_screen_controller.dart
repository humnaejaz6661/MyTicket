// my_ticket_screen_controller.dart
import 'package:get/get.dart';
import 'package:my_ticket/modules/my_ticket_screen/model/ticket_model.dart';

class MyTicketScreenController extends GetxController {
  var selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  final upcomingList = [
    TicketModel(
      title: 'Summer Music Festival',
      badge: 'Standard',
      price: '\$54.00',
      location: 'Central Park',
      orderId: 'ORDER-98788-8596',
      ticketId: 'Ticket-12345-5678',
      image: 'assets/images/ticket_event1.png',
      purchaseDate: 'June 5, 2023',
      date: 'July 15-17, 2023',
      time: "12:00 PM-11:00 PM",
      seats: 1,
    ),
    TicketModel(
      title: 'Food & Wine Expo',
      badge: 'VIP',
      price: '\$120.00',
      location: 'Central Park',
      orderId: 'ORDER-12345-6789',
      ticketId: 'Ticket-12345-5678',
      image: 'assets/images/ticket_event2.png',
      purchaseDate: 'June 10, 2023',
      date: 'August 15-17, 2023',
      time: "12:00 PM-11:00 PM",
      seats: 2,
    ),
  ];

  final pastList = [
    TicketModel(
      title: 'Summer Music Festival',
      badge: 'Standard',
      price: '\$54.00',
      location: 'Central Park',
      orderId: 'ORDER-98788-8596',
      ticketId: 'Ticket-12345-5678',
      image: 'assets/images/ticket_event1.png',
      purchaseDate: 'June 5, 2023',
      date: 'July 15-17, 2023',
      time: "12:00 PM-11:00 PM",
      seats: 1,
    ),
    TicketModel(
      title: 'Food & Wine Expo',
      badge: 'VIP',
      price: '\$120.00',
      location: 'Central Park',
      orderId: 'ORDER-12345-6789',
      ticketId: 'Ticket-12345-5678',
      image: 'assets/images/ticket_event2.png',
      purchaseDate: 'June 10, 2023',
      date: 'August 15-17, 2023',
      time: "12:00 PM-11:00 PM",
      seats: 2,
    ),
  ];
}
