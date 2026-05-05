import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/modules/home/view/end_drawer_screen.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_screen_controller.dart';
import 'package:my_ticket/modules/murshid/view/components/murshid_screen_components.dart';

class MurshidScreen extends StatelessWidget {
  MurshidScreen({super.key});
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MurshidScreenController>(
      init: MurshidScreenController(),
      builder: (controller) => Appbackground(
        scaffoldKey: _scaffoldKey,
        showBackButton: true,
        title: "Murshid",
        showSearchBar: true,
        endDrawer: Drawer(
          child: EndDrawerScreen(),
        ),
        onFilterTap: () {
          _scaffoldKey.currentState?.openEndDrawer();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.guide.length,
                itemBuilder: (context, index) {
                  return MurshidScreenComponents.guideProfile(
                      controller.guide[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
