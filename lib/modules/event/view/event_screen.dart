import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/modules/event/controller/event_screen_controller.dart';
import 'package:my_ticket/modules/event/model/event_model.dart';
import 'package:my_ticket/modules/event/view/components/event_screen_components.dart';
import 'package:my_ticket/modules/home/view/end_drawer_screen.dart';

class EventScreen extends StatelessWidget {
  EventScreen({
    super.key,
  });
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: EventScreenController(),
      builder: (controller) => Appbackground(
        scaffoldKey: _scaffoldKey,
        showBackButton: true,
        showSearchBar: true,
        title: "Events",
        endDrawer: Drawer(
          child: EndDrawerScreen(),
        ),
        onFilterTap: () {
          _scaffoldKey.currentState?.openEndDrawer();
        },
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.event.length,
                    itemBuilder: (context, index) {
                      final EventModel events = controller.event[index];
                      return EventScreenComponents.RecommendedEventCardd(
                          context: context, event: events, index: index);
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
