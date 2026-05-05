import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:my_ticket/modules/home/view/bottom_navbar_screen.dart';
import 'package:my_ticket/modules/home/controller/bottom_navbar_controller.dart';
import 'package:my_ticket/core/Utils/appbar.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/my_ticket_screen/view/my_ticket_screen.dart';

class Appbackground extends StatelessWidget {
  Appbackground({
    super.key,
    this.child,
    this.showBottomBar = false,
    this.title,
    this.showSearchBar = false,
    this.showProfile = false,
    this.showBackButton = false,
    this.subtitle,
    this.bottomBar,
    this.endDrawer,
    this.scaffoldKey,
    this.onFilterTap,
  });
  final Widget? child;

  final bool showBottomBar;
  final Widget? bottomBar;
  final String? title;
  final bool showSearchBar;
  final bool showProfile;
  final bool showBackButton;
  final Widget? endDrawer;
  final VoidCallback? onFilterTap;
  final GlobalKey<ScaffoldState>? scaffoldKey;

  final String? subtitle;
  final controller = Get.put(BottomNavbarController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      resizeToAvoidBottomInset: true,
      endDrawer: endDrawer,
      onEndDrawerChanged: (isOpened) {
        if (!isOpened) {
          //  FocusScope.of(context).unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      appBar: (title == null &&
              !showSearchBar &&
              !showProfile &&
              !showBackButton &&
              subtitle == null)
          ? null
          : CustomAppBar(
              titleText: title,
              showSearchBar: showSearchBar,
              showProfile: showProfile,
              showBackButton: showBackButton,
              subtitleText: subtitle,
              onFilterTap: onFilterTap,
            ),
      body: Container(
        width: double.infinity,
        //  height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/background_image.png'),
                fit: BoxFit.cover)),
        child: child,
      ),
      floatingActionButtonLocation:
          showBottomBar ? FloatingActionButtonLocation.centerDocked : null,
      floatingActionButton: showBottomBar
          ? FloatingActionButton(
              onPressed: () {
                Get.to(() => MyTicketScreen());
              },
              backgroundColor: Appcolor.primaryColor,
              shape: CircleBorder(),
              child: Image.asset('assets/images/fab_icon.png'),
            )
          : null,
      bottomNavigationBar: showBottomBar
          ? CustomBottomAppBar(
              onTap: (index) {
                controller.changeIndex(index);
              },
            )
          : bottomBar ?? null,
    );
  }
}
