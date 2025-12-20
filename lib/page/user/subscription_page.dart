import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/user/drawer_screen.dart';
import 'package:happyspace/page/user/user_home.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SubscriptionPage extends StatelessWidget {
  const SubscriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 0
          ),
          child: Column(
            children: [
              Row(
                    children: [
                       DiamondMenuIcon(
                icon: Remix.arrow_left_s_line,
                clr: MyColors.primary,
                clr1: MyColors.white,
                onPressed: () {
                  Get.offAll(const UserDrawer());
                },
              ),
                      SizedBox(
                        width: 15.w,
                      ),
                      text_widget('Subscription Plan',
                                    fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff1E1E1E)),
                    ],
                  ),
                  SizedBox(
                    height: 6.h,
                  ),
                  Container(
                    height: 11.h,
                    width: 100.w,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                      color: const Color(0xffEAEAEA),
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            text_widget('Plan 1',
                                    fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff1E1E1E)),
                                  const Spacer(),
                                  text_widget('\$12/mo',
                                    fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xffFB0202)),
                          ],
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry',
                                    fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff1E1E1E)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Container(
                    height: 11.h,
                    width: 100.w,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffF8F8F8),
                      border: Border.all(
                      color: const Color(0xffFB0202),
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            text_widget('Plan 2',
                                    fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff1E1E1E)),
                                  const Spacer(),
                                  text_widget('\$24/mo',
                                    fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xffFB0202)),
                          ],
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry',
                                    fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff1E1E1E)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Container(
                    height: 11.h,
                    width: 100.w,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                      color: const Color(0xffEAEAEA),
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            text_widget('Plan 3',
                                    fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff1E1E1E)),
                                  const Spacer(),
                                  text_widget('\$56/mo',
                                    fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xffFB0202)),
                          ],
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry',
                                    fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff1E1E1E)),
                      ],
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}