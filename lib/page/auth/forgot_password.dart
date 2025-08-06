import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/auth/send_otp.dart';
import 'package:happyspace/page/auth/singup_page.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset("assets/icons/shape.png"),
                Positioned.fill(child: Align(
                  alignment: Alignment.topLeft,
                  child:    Padding(
                    padding: const EdgeInsets.symmetric(horizontal:18.0,vertical: 22),
                    child: DiamondMenuIcon(icon: Remix.arrow_left_s_line,clr: MyColors.primary,
                              clr1: MyColors.white,
                              ),
                  ),
                ))
              ],
            ),
            SizedBox(height: 3.h),
                       Center(
                         child: Image.asset("assets/icons/logo.png",
                         color: Colors.white,
                         height: 4.7.h,
                         ),
                       ),
            SizedBox(height: 4.h),
            Center(
              child: text_widget("Forget Password",
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.center,
              color: Colors.black,
              ),
            ),
            SizedBox(height: 2.h),
            Center(
              child: text_widget("Please Enter Your Email",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
              color: Colors.black54,
              ),
            ),  
            SizedBox(height: 6.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:22.0),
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
                                          bColor: Colors.transparent,

                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                      
                                   

  SizedBox(height: 23.h),

                                        gradientButton("Send Code",
                                            font: 16, txtColor: MyColors.white,
                                            ontap: () {
                                         Get.to(SendOtp());
                                        },
                                            width: 90,
                                            height: 5.5,
                                            radius: BorderRadius.circular(40),
                                            isColor: true,
                                            clr: MyColors.primary),
                                        SizedBox(height: 7.h),

                                        SizedBox(height: 13.h),
                                        

                ],
              ),
            )


          ],
        ),
      ),
    );
  }
}