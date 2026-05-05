import 'package:flutter/material.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';

class EventFilterScreenComponents {
  static Widget eventAd(final EventModel event) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white),
      ),
      child: Row(
        children: [
          Container(
            width: 98,
            height: 92,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/event_img3.png",
                  width: 95,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Add your business here",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Appcolor.secondaryColor,
                  ),
                ),
                SizedBox(height: 6),
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Text(
                        "Sign up/ refer a business",
                        style: TextStyle(
                          fontSize: 10,
                          color: Appcolor.primaryColor,
                          decoration: TextDecoration.underline,
                          decorationThickness: 1.6,
                          decorationColor: Appcolor.primaryColor,
                          fontWeight: FontWeight.w400,
                          height: 2,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right,
                        color: Appcolor.primaryColor,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget eventList(final EventModel event) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              event.image ?? "",
              width: 95,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (event.area != null)
                  Text(
                    event.area!,
                    style: TextStyle(
                      fontSize: 10,
                      color: Appcolor.primaryColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                SizedBox(height: 2),
                Text(
                  event.title ?? "",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Appcolor.secondaryColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  "#1 of 90 things to do in Muscat",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: Appcolor.secondaryColor,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        event.location!,
                        style: TextStyle(
                          fontSize: 10,
                          color: Appcolor.secondaryColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                if (event.rating != null && event.reviewCount != null)
                  Column(
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Text(
                              event.rating!.toString(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Appcolor.primaryColor,
                              ),
                            ),
                            SizedBox(width: 15),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ratingStars(event.rating!),
                                Text(
                                  "Based on ${event.reviewCount} Reviews",
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Appcolor.secondaryColor,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(width: 4),
                      // Column(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     ratingStars(event.rating!),
                      //     Text(
                      //       "Based on ${event.reviewCount} Reviews",
                      //       style: TextStyle(
                      //         fontSize: 11,
                      //         color: Appcolor.secondaryColor,
                      //       ),
                      //       overflow: TextOverflow.ellipsis,
                      //     ),
                      //   ],
                      // )
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget ratingStars(double rating) {
    final fullStars = rating.floor();
    final hasHalf = (rating - fullStars) >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < fullStars) {
          return Icon(Icons.star, color: Appcolor.yellow, size: 17);
        } else if (i == fullStars && hasHalf) {
          return Icon(Icons.star_half, color: Appcolor.yellow, size: 17);
        } else {
          return Icon(Icons.star_border, color: Appcolor.yellow, size: 17);
        }
      }),
    );
  }
}
