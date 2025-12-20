import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/controller/auth_controller.dart';
import 'package:happyspace/page/auth/forgot_password.dart';
import 'package:happyspace/page/auth/singup_page.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';

import 'package:responsive_sizer/responsive_sizer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthController auth = AuthController.to;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/icons/shape.png"),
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
                "Login",
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 2.h),
            Center(
              child: text_widget(
                "Welcome back, please login to your account",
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
                  text_widget("Email Address",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                  SizedBox(height: 0.8.h),

                  textFieldWithPrefixSuffuxIconAndHintText(
                    "Email address...",
                    controller: emailController,
                    radius: 12,
                    bColor: Colors.transparent,
                    fillColor: const Color(0xffF8F8F8),
                    hintColor: const Color(0xff6B6B6B),
                  ),

                  SizedBox(height: 2.h),

                  text_widget("Password",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                  SizedBox(height: 0.8.h),

                  textFieldWithPrefixSuffuxIconAndHintText(
                    "Email password...",
                    controller: passwordController,
                    radius: 12,
                    obsecure: true,
                    isSuffix: true,
                    bColor: Colors.transparent,
                    fillColor: const Color(0xffF8F8F8),
                    hintColor: const Color(0xff6B6B6B),
                  ),

                  SizedBox(height: 2.h),

                  Align(
                    alignment: Alignment.centerRight,
                    child: onPress(
                      ontap: () {
                        Get.to(const ForgotPassword());
                      },
                      child: text_widget(
                        "Forgot Password?",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: MyColors.primary,
                      ),
                    ),
                  ),

                  SizedBox(height: 11.h),

                  Obx(
                    () => gradientButton(
                      auth.isLoading.value ? "Signing In..." : "Sign In",
                      font: 16,
                      txtColor: MyColors.white,
                      ontap: auth.isLoading.value
                          ? null
                          : () {
                              auth.login(
                                email: emailController.text,
                                password: passwordController.text,
                              );
                            },
                      width: 90,
                      height: 5.5,
                      radius: BorderRadius.circular(40),
                      isColor: true,
                      clr: MyColors.primary,
                    ),
                  ),

                  SizedBox(height: 7.h),

                  Row(
                    children: [
                      const Spacer(),
                      onPress(
                        ontap: () {
                          Get.to(const SingupPage());
                        },
                        child: text_widget(
                          "Don't have an account?",
                          fontSize: 14.sp,
                          color: Colors.black,
                        ),
                      ),
                      onPress(
                        ontap: () {
                          Get.to(const SingupPage());
                        },
                        child: text_widget(
                          " Sign up",
                          fontSize: 14.sp,
                          color: MyColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                    ],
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
