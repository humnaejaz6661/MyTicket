import 'package:my_ticket/modules/event/model/event_detail_model.dart';

class EventModel {
  final String? image;
  final String? title;
  final double? amount;
  final String? date;
  final String? dateTime;
  final String? time;
  final String? category;
  final String? location;
  final String? ranking;
  final String? area;
  final double? rating;
  final int? reviewCount;
  final String? profile;
  final String? name;
  //final List<EventDetailModel>? sections;

  EventModel(
      {required this.image,
      required this.title,
      //  this.sections,
      this.amount,
      this.dateTime,
      this.profile,
      this.name,
      this.time,
      this.date,
      this.ranking,
      this.category,
      this.area,
      this.rating,
      this.reviewCount,
      this.location});
}




//null saftey && How we handle Null safety in our Models