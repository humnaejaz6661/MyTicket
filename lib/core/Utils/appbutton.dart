import 'package:flutter/material.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

class AppButton {
  static primarybUtton(BuildContext context,
      {GestureTapCallback? onTap,
      double? width,
      Color? color,
      Color? textColor,
      Color? backgroundColor,
      Color? foregroundColor,
      Color? borderColor,
      bool isDark = true,
      String title = "title",
      String? imagepath}) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(width ?? MediaQuery.of(context).size.width, 50),
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        //elevation: 0,
        shape: RoundedRectangleBorder(
          side:
              BorderSide(width: 1, color: borderColor ?? Appcolor.primaryColor),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
                color: foregroundColor,
                fontSize: 14,
                fontWeight: FontWeight.w600),
          )
        ],
      ),
    );
  }
}
