import 'package:flutter/material.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';
import 'package:my_ticket/modules/my_ticket_screen/model/ticket_model.dart';

import 'package:my_ticket/modules/my_ticket_screen/view/components/my_ticket_screen_detail_components.dart';

class MyTicketScreenDetail extends StatelessWidget {
  MyTicketScreenDetail({super.key, required this.ticket});
  final TicketModel ticket;

  @override
  Widget build(BuildContext context) {
    return Appbackground(
      showBackButton: true,
      title: "Ticket Details",
      showBottomBar: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            MyTicketScreenDetailComponents.QR(ticket: ticket),
            MyTicketScreenDetailComponents.buildButtons(context),
            MyTicketScreenDetailComponents.eventCard(
              ticket: ticket,
              onViewDetails: () {},
            )
          ],
        ),
      ),
    );
  }
}
