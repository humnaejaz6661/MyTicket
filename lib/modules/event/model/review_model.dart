class ReviewModel {
  final String name;
  final String date;
  final double rating;
  final String comment;
  final String? avatarUrl;

  ReviewModel({
    required this.name,
    required this.date,
    required this.rating,
    required this.comment,
    this.avatarUrl,
  });
}
