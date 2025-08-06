import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

    Timer(Duration(seconds: 2), () async {
      // currentUser.id == ''
      //     ? Get.offAll(LoginPage())
      //     : await Get.find<AuthController>().checkEmailVarification() == false
      //         ? Get.offAll(EmailVerify())
      //         : Get.offAll(UserDrawer());
      Get.offAll(ChooseUser());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
            child: Image.asset(
          'assets/images/sp.png',
          height: 100.h,
          width: 100.w,
          fit: BoxFit.cover,
        )
            // 'assets/images/img3.jpg'
            ),
      
      ],
    );
  }
}
