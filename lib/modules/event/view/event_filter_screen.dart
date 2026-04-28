import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/modules/event/controller/event_filter_screen_controller.dart';
import 'package:my_ticket/modules/event/view/components/event_filter_screen_components.dart';
import 'package:my_ticket/modules/home/view/end_drawer_screen.dart';

class EventFilterScreen extends StatelessWidget {
  EventFilterScreen({super.key});
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventFilterScreenController>(
      init: EventFilterScreenController(),
      builder: (controller) => Appbackground(
        scaffoldKey: _scaffoldKey,

        showProfile: true,
        showBottomBar: true,

        // title: "Event",
        showSearchBar: true,
        endDrawer: Drawer(
          child: EndDrawerScreen(),
        ),
        onFilterTap: () {
          //FocusScope.of(context).unfocus();
          _scaffoldKey.currentState?.openEndDrawer();
        },
        //showBackButton: true,
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: ListView.builder(
            padding: EdgeInsets.only(top: 4, bottom: 16),
            itemCount: controller.Events.length,
            itemBuilder: (context, index) {
              final event = controller.Events[index];

              if (index == 2) {
                return EventFilterScreenComponents.eventAd(event);
              }

              return EventFilterScreenComponents.eventList(event);
            },
          ),
        ),
      ),
    );
  }
}
