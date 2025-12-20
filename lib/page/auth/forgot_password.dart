import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/controller/auth_controller.dart';

import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:remixicon/remixicon.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController emailController = TextEditingController();
  final AuthController auth = AuthController.to;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset("assets/icons/shape.png"),
                Positioned(
                  top: 22,
                  left: 18,
                  child: DiamondMenuIcon(
                    icon: Remix.arrow_left_s_line,
                    clr: MyColors.primary,
                    clr1: MyColors.white,
                    onPressed: () => Get.back(),
                  ),
                ),
              ],
            ),

            SizedBox(height: 3.h),

            Center(
              child: Image.asset(
                "assets/icons/logo.png",
                height: 4.7.h,
              ),
            ),

            SizedBox(height: 4.h),

            Center(
              child: text_widget(
                "Forget Password",
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 2.h),

            Center(
              child: text_widget(
                "Please Enter Your Email",
                fontSize: 14.sp,
                color: Colors.black54,
              ),
            ),

            SizedBox(height: 6.h),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text_widget(
                    "Email Address",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),

                  SizedBox(height: 0.8.h),

                  textFieldWithPrefixSuffuxIconAndHintText(
                    "Email address...",
                    controller: emailController,
                    radius: 12,
                    bColor: Colors.transparent,
                    fillColor: const Color(0xffF8F8F8),
                    hintColor: const Color(0xff6B6B6B),
                  ),

                  SizedBox(height: 23.h),

                Obx(
  () => gradientButton(
    auth.isLoading.value ? "Sending..." : "Send Code",
    font: 16,
    txtColor: MyColors.white,
    ontap: auth.isLoading.value
        ? null
        : () async {
            await auth.forgotPassword(
              emailController.text.trim(),
            );
          },
    width: 90,
    height: 5.5,
    radius: BorderRadius.circular(40),
    isColor: true,
    clr: MyColors.primary,
  ),
),


                  SizedBox(height: 13.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
