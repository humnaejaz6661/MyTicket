import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/core/Utils/appbutton.dart';
import 'package:my_ticket/core/theme/appcolor.dart';
import 'package:my_ticket/modules/murshid/model/murshid_detail_model.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';

import 'package:my_ticket/modules/home/view/end_drawer_screen.dart';
import 'package:my_ticket/modules/murshid/controller/murshid_screen_controller.dart';
import 'package:my_ticket/modules/murshid/model/murshid_screen_model.dart';
import 'package:my_ticket/modules/murshid/view/components/murshid_detail_screen_components.dart';

class MurshidDetailScreen extends StatelessWidget {
  MurshidDetailScreen({super.key, required this.model});
  final MurshidScreenModel model;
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
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    MurshidDetailScreenComponents.guideProfile(model),
                    SizedBox(
                      height: 10,
                    ),
                    ListView.builder(
                        // padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: controller.sections.length,
                        itemBuilder: (context, index) {
                          final section = controller.sections[index];
                          final bool isTicketRow =
                              section.sectionType == ItemType.ticketRow;
                          Widget child = SizedBox.shrink();

                          switch (section.sectionType) {
                            case ItemType.description:
                              child = MurshidDetailScreenComponents
                                  .buildDescription(section, index);
                              break;
                            case ItemType.bullets:
                              child =
                                  MurshidDetailScreenComponents.buildBullets(
                                      section);
                              break;

                            default:
                              child = SizedBox.shrink();
                              break;
                          }

                          return Padding(
                            padding: isTicketRow
                                ? EdgeInsets.zero
                                : EdgeInsets.symmetric(horizontal: 10),
                            child: child,
                          );
                        }),
                  ],
                ),
              ),
              MurshidDetailScreenComponents.buildTours(
                  model.name ?? "", controller.tours, model),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: AppButton.primarybUtton(
                  context,
                  title: "Reserve",
                  foregroundColor: Appcolor.whiteColor,
                  backgroundColor: Appcolor.primaryColor,
                  onTap: () {
                    // Get.to
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
