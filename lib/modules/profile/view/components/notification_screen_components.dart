import 'package:flutter/material.dart';
import 'package:my_ticket/core/theme/appcolor.dart';

class NotificationScreenComponents {
  static Widget buildList({
    required List<Map<String, dynamic>> list,
    required Function(int, bool) onToggle,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Appcolor.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Appcolor.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: list.length,
        separatorBuilder: (_, __) => Divider(
          height: 1,
          indent: 16,
          endIndent: 16,
          color: Colors.grey[100],
        ),
        itemBuilder: (context, index) {
          final item = list[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Appcolor.secondaryColor,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        item['subtitle'],
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: item['isEnabled'],
                  onChanged: (val) => onToggle(index, val),
                  activeColor: Colors.white,
                  activeTrackColor: Appcolor.primaryColor,
                  inactiveThumbColor: Appcolor.whiteColor,
                  inactiveTrackColor: Colors.grey[100],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
