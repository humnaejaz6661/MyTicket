import 'package:flutter/material.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

class AppButton {
  static primarybUtton(BuildContext context,
      {GestureTapCallback? onTap,
      double? width,
      double? height,
      Color? color,
      Color? textColor,
      Color? backgroundColor,
      Color? foregroundColor,
      Color? borderColor,
      bool isDark = true,
      String? iconPath,
      String title = "title",
      String? imagepath}) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        fixedSize:
            Size(width ?? MediaQuery.of(context).size.width, height ?? 50),
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          side:
              BorderSide(width: 1, color: borderColor ?? Appcolor.primaryColor),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconPath != null)
            Image.asset(
              iconPath,
              height: 20,
              width: 20,
              color: foregroundColor,
            ),
          SizedBox(width: 3),
          Text(
            title,
            style: TextStyle(
                color: foregroundColor,
                fontSize: 14,
                fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
