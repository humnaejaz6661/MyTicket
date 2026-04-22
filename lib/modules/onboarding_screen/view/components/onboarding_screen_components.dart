import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

class OnboardingComponents {
  static Widget textImageWidget(
    BuildContext context,
    String imgPath,
    String title,
    String description,
  ) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * .6,
          child: Image.asset(
            imgPath,
            height: 300,
            fit: BoxFit.fill,
          ),
        ),
        SizedBox(height: 20),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Appcolor.secondaryColor,
              fontFamily: 'DagnyWebW03-Black',
              fontSize: 30,
              fontWeight: FontWeight.w900),
        ).marginOnly(top: 5, left: 12, right: 12),
        SizedBox(height: 15),
        Text(
          description,
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Appcolor.secondaryColor,
              fontFamily: 'DagnyWebW03-Black',
              fontSize: 16,
              fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}
