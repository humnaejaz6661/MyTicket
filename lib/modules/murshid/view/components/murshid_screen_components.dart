import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';
import 'package:my_ticket/modules/murshid/view/murshid_detail_screen.dart';

class MurshidScreenComponents {
  static Widget guideProfile(MurshidScreenModel guide) {
    return GestureDetector(
      onTap: () => Get.to(() => MurshidDetailScreen(model: guide)),
      child: Container(
        margin: EdgeInsets.only(top: 12),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Appcolor.whiteColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Image.asset(
                guide.image!,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    guide.name!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: Appcolor.primaryColor,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on,
                          size: 17, color: Appcolor.primaryColor),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          guide.location!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Appcolor.secondaryColor),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(Icons.language,
                          size: 15, color: Appcolor.primaryColor),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          guide.languages!.join(", "),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Appcolor.secondaryColor),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "${guide.price!.toInt()} OMR ",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Appcolor.secondaryColor,
                          ),
                        ),
                        TextSpan(
                          text: "per group (${guide.tourists} tourists)",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: Appcolor.secondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 19, color: Appcolor.secondaryColor),
          ],
        ),
      ),
    );
  }
}
