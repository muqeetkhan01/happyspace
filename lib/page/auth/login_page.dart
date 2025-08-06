import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/auth/forgot_password.dart';
import 'package:happyspace/page/auth/singup_page.dart';
import 'package:happyspace/page/service_provider/vendor_home.dart';
import 'package:happyspace/page/user/drawer_screen.dart';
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
              child: text_widget("Login",
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.center,
              color: Colors.black,
              ),
            ),
            SizedBox(height: 2.h),
            Center(
              child: text_widget("Welcome back, please login to your account",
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
                                          bColor: Colors.transparent,

                                          isSuffix: true,
                                          hintColor: Color(0xff6B6B6B),
                                          // controller: _.email,
                                          // color: ,
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                        SizedBox(height: 2.h),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: onPress(
                                            ontap: (){
                                              Get.to(ForgotPassword());
                                            },
                                            child: text_widget("Forgot Password?",
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: MyColors.primary,
                                            ),
                                          ),
                                        ),

  SizedBox(height: 11.h),

                                        gradientButton("Sign In",
                                            font: 16, txtColor: MyColors.white,
                                            ontap: () {
                                           userType==1?Get.offAll(UserDrawer()):userType==2?Get.offAll(VendorHome()):null;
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
                                                Get.to(SingupPage());
                                              },
                                              child: text_widget("Don't have an account? ",
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ),
                                            
                                            onPress(
                                              ontap: (){
                                                Get.to(SingupPage());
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