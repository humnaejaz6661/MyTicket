import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';

import 'package:my_ticket/modules/experience/controller/experience_screen_controller.dart';
import 'package:my_ticket/modules/experience/model/experience_screen_model.dart';
import 'package:my_ticket/modules/experience/view/components/experiene_screen_components.dart';
import 'package:my_ticket/modules/home/view/end_drawer_screen.dart';

class ExperienceScreen extends StatelessWidget {
  ExperienceScreen({
    super.key,
  });
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExperienceScreenController>(
      init: ExperienceScreenController(),
      builder: (controller) => Appbackground(
        scaffoldKey: _scaffoldKey,
        showBackButton: true,
        showSearchBar: true,
        title: "Experience",
        endDrawer: Drawer(
          child: EndDrawerScreen(),
        ),
        onFilterTap: () {
          _scaffoldKey.currentState?.openEndDrawer();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                    //   physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    physics: BouncingScrollPhysics(),
                    itemCount: controller.experience.length,
                    itemBuilder: (context, index) {
                      final ExperienceScreenModel experience =
                          controller.experience[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          top: index == 0 ? 16 : 0,
                          bottom: index == controller.experience.length - 1
                              ? 16
                              : 0,
                        ),
                        child: ExperieneScreenComponents.RecommendedEventCardd(
                            context: context,
                            experience: experience,
                            index: index),
                      );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
