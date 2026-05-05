class TicketModel {
  final String? title;
  final String? badge;
  final String? price;
  final String? location;
  final String? orderId;
  final String? ticketId;
  final String? image;
  final String? purchaseDate;
  final String? date;
  final String? time;

  final int? seats;

  TicketModel({
    this.title,
    this.time,
    this.ticketId,
    this.orderId,
    this.location,
    this.badge,
    this.price,
    this.date,
    this.purchaseDate,
    this.image,
    this.seats,
  });
}
