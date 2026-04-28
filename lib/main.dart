import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:my_ticket/modules/home/view/end_drawer_screen.dart';
import 'package:my_ticket/modules/event/view/event_filter_screen.dart';
import 'package:my_ticket/modules/onboarding_screen/view/onboarding_screen.dart';
import 'package:my_ticket/modules/onboarding_screen/view/splash_screen.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(const MyApp());
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: '',
      home: OnboardingScreen(),
      //home: EventFilter(),
      //home: EndDrawerScreen(),
    );
  }
}
