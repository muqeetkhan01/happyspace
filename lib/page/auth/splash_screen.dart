import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/controller/auth_controller.dart';
import 'package:happyspace/page/auth/choose_user.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () async {
      final auth = AuthController.to;

      if (auth.currentUser == null) {
        Get.offAll(const ChooseUser());
      } else {
        await auth.handleAuthState();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset(
        'assets/images/sp.png',
        height: 100.h,
        width: 100.w,
        fit: BoxFit.cover,
      ),
    );
  }
}
