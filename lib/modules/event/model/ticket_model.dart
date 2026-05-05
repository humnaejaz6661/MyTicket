import 'dart:ui';

class TicketModel {
  final String title;
  final String description;
  final List<String> includes;
  final String price;
  final Color backgroundColor;
  final Color titleColor;
  final Color priceColor;
  int quantity;

  TicketModel({
    required this.title,
    required this.description,
    required this.includes,
    required this.price,
    required this.backgroundColor,
    required this.titleColor,
    required this.priceColor,
    this.quantity = 0,
  });
  double get priceValue => double.tryParse(price.replaceAll('\$', '')) ?? 0.0;
}
