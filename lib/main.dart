import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/page/auth/splash_screen.dart';
import 'package:happyspace/page/user/drawer_screen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(UserDrawerController());
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(builder: (context, orientation, screenType) {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(),
        defaultTransition: Transition.noTransition,
        home: SplashScreen(),
      );
    });
  }
}
