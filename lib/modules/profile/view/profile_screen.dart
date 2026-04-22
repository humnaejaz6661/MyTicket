import 'package:flutter/material.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Appbackground(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text("Profile Screen"),
          ),
        ],
      ),
    );
  }
}
