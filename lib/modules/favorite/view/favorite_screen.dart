import 'package:flutter/material.dart';
import 'package:my_ticket/core/Utils/appbackground.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Appbackground(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text("Favorite Screen"),
          ),
        ],
      ),
    );
  }
}
