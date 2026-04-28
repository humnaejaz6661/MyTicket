import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/modules/favorite/view/favorite_screen.dart';
import 'package:my_ticket/modules/home/controller/bottom_navbar_controller.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/home/view/home_screen.dart';
import 'package:my_ticket/modules/profile/view/profile_screen.dart';
import 'package:my_ticket/modules/search/view/search_screen.dart';

class CustomBottomAppBar extends StatelessWidget {
  final Function(int) onTap;

  CustomBottomAppBar({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavbarController>(
      init: BottomNavbarController(),
      builder: (controller) => BottomAppBar(
        shadowColor: Appcolor.primaryColor,
        elevation: 10,
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: 80,
        color: Appcolor.whiteColor,
        shape: CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            navigationItem(
                0, Icons.home_outlined, "Discover", HomeScreen(), controller),
            navigationItem(
                1, Icons.search_outlined, "Search", SearchScreen(), controller),
            SizedBox(width: 40),
            navigationItem(2, Icons.favorite_outline, "Favorite",
                FavoriteScreen(), controller),
            navigationItem(3, Icons.person_outline, "Profile", ProfileScreen(),
                controller),
          ],
        ),
      ),
    );
  }
}

Widget navigationItem(int index, IconData icon, String label, Widget page,
    BottomNavbarController controller) {
  return GetBuilder<BottomNavbarController>(
    builder: (controller) {
      bool isSelected = controller.currentIndex == index;

      return InkWell(
        onTap: () {
          controller.changeIndex(index);
          Get.to(() => page);
        },
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Padding(
          padding: EdgeInsets.all(6.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? Appcolor.primaryColor : Colors.grey,
                size: 25,
              ),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Appcolor.primaryColor : Colors.grey,
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
