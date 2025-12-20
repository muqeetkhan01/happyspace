import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/auth/login_page.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_widget.dart';

import 'package:responsive_sizer/responsive_sizer.dart';

class ChooseUser extends StatefulWidget {
  const ChooseUser({super.key});

  @override
  State<ChooseUser> createState() => _ChooseUserState();
}

class _ChooseUserState extends State<ChooseUser> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
         Container(
          decoration: BoxDecoration(
            color: MyColors.white
          ),
         ),
          Positioned.fill(
              child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icons/logo.png',
                    height: 15.h,
                    width: 15.h,
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: text_widget(
                      'Get Your Service  ',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.center,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  onPress(
                    ontap: () {
                      setState(() {
                        userType = 1;
                      });
                      Timer(const Duration(seconds: 1), () {
                                        Get.offAll(const LoginPage());

                      });
                    },
                    child: Container(
                      // height: 14.h,
                      width: 100.w,
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                      decoration: BoxDecoration(
                          color: userType == 1
                              ? MyColors.primary
                              : const Color(0xffF8F8F8),
                          borderRadius: BorderRadius.circular(15)),
                      child: Row(children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/images/user.png',
                              color: userType == 1 ? MyColors.white : Colors.black,
                              height: 2.5.h,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            text_widget(
                              'User Side'.toUpperCase(),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                           color: userType == 1 ? MyColors.white : Colors.black,
                            ),
                            const SizedBox(
                              height: 3,
                            ),
                            text_widget(
                                'Lorem Ipsum is simply dummy text of the printing\nand typesetting industry.'.tr,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: userType == 1 ? MyColors.white.withOpacity(0.9) : Colors.black,)
                          ],
                        ),
                        const Spacer(),
                        Image.asset(
                            userType == 1
                                ? 'assets/icons/df6.png'
                                : 'assets/icons/df8.png',
                                 color: userType == 1 ? MyColors.white : MyColors.primary,
                            height: 3.h)
                      ]),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  onPress(
                    ontap: () {
                      setState(() {
                        userType = 2;
                      });
                      Timer(const Duration(seconds: 1), () {
                        Get.offAll(const LoginPage());
                      });
                    },
                    child:  Container(
                      // height: 14.h,
                      width: 100.w,
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                      decoration: BoxDecoration(
                          color: userType == 2
                              ? MyColors.primary
                              : const Color(0xffF8F8F8),
                          borderRadius: BorderRadius.circular(15)),
                      child: Row(children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/images/spp.png',
                              color: userType == 2 ? MyColors.white : Colors.black,
                              height: 2.5.h,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            text_widget(
                              'service PROVIDER'.toUpperCase(),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                           color: userType == 2 ? MyColors.white : Colors.black,
                            ),
                            const SizedBox(
                              height: 3,
                            ),
                            text_widget(
                                'Lorem Ipsum is simply dummy text of the printing\nand typesetting industry.'.tr,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: userType == 2 ? MyColors.white.withOpacity(0.9) : Colors.black,)
                          ],
                        ),
                        const Spacer(),
                        Image.asset(
                            userType == 1
                                ? 'assets/icons/df6.png'
                                : 'assets/icons/df8.png',
                                 color: userType == 2 ? MyColors.white : MyColors.primary,
                            height: 3.h)
                      ]),
                    ),
                 )
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}
