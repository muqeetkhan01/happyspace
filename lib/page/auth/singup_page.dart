import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/auth/login_page.dart';
import 'package:happyspace/page/auth/verification_page.dart';
import 'package:happyspace/page/service_provider/vendor_home.dart';
import 'package:happyspace/page/user/drawer_screen.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/icons/shape.png"),
            SizedBox(height: 3.h),
                       Center(
                         child: Image.asset("assets/icons/logo.png",
                         height: 4.7.h,
                         ),
                       ),
            SizedBox(height: 4.h),
            Center(
              child: text_widget("Lets Get Started",
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.center,
              color: Colors.black,
              ),
            ),
            SizedBox(height: 2.h),
            Center(
              child: text_widget("Create An Account Of Direct Task",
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
                   text_widget("Name",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "John Doe",
                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
                                          bColor: Colors.transparent,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                        SizedBox(height: 2.h),
                                         text_widget("Email",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "Johndeogh@gmail.com",
                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
                                          bColor: Colors.transparent,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                          SizedBox(height: 2.h),
                                         text_widget("Phone",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "+1 215 5645646",
                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
                                          bColor: Colors.transparent,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                         SizedBox(height: 2.h),
                                         text_widget("Address",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "New York",
                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
                                          bColor: Colors.transparent,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                        userType==2?Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 2.h),
                                         text_widget("Experience",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "3 Years",
                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
                                          bColor: Colors.transparent,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                          ],
                                        ):SizedBox(),
                                        SizedBox(height: 2.h),
                                         text_widget("Password",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "Email password...",
                                          radius: 12,
                                          obsecure: true,
                                          isSuffix: true,
                                          hintColor: Color(0xff6B6B6B),
                                          // controller: _.email,
                                          // color: ,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                         SizedBox(height: 2.h),
                                         text_widget("Confirm Password",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "Email confirm password...",
                                          radius: 12,
                                          obsecure: true,
                                          isSuffix: true,
                                          hintColor: Color(0xff6B6B6B),
                                          // controller: _.email,
                                          // color: ,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                        SizedBox(height: 2.h),
                                       

  SizedBox(height: 11.h),

                                        gradientButton("Sign Up",
                                            font: 16, txtColor: MyColors.white,
                                            ontap: () {
                                         Get.to(VerificationPage());
                                         
                                        },
                                            width: 90,
                                            height: 5.5,
                                            radius: BorderRadius.circular(40),
                                            isColor: true,
                                            clr: MyColors.primary),
                                        SizedBox(height: 7.h),

                                        Row(
                                          children: [
                                            Spacer(),
                                            onPress(
                                              ontap: (){
                                                Get.to(LoginPage());
                                              },
                                              child: text_widget("Don't have an account? ",
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ),
                                            
                                            onPress(
                                              ontap: (){
                                                Get.to(LoginPage());
                                              },
                                              child: text_widget(" Singup",
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: MyColors.primary,
                                              ),
                                            ),
                                            Spacer(),

                                          ],
                                        ),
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