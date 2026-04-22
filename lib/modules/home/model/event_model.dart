class EventModel {
  final String image;
  final String title;
  final double? amount;
  final String? dateTime;
  final String? category;
  final String? location;
  final String? ranking;
  final String? area;
  final double? rating;
  final int? reviewCount;

  EventModel(
      {required this.image,
      required this.title,
      this.amount,
      this.dateTime,
      this.ranking,
      this.category,
      this.area,
      this.rating,
      this.reviewCount,
      this.location});
}
