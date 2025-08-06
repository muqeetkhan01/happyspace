import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/auth/login_page.dart';
import 'package:happyspace/page/service_provider/vendor_home.dart';
import 'package:happyspace/page/user/drawer_screen.dart';
import 'package:happyspace/page/user/subscription_page.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class DeleteServicePage extends StatelessWidget {
  const DeleteServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Stack(
        children: [
          Image.asset('assets/icons/za.png',
          fit: BoxFit.fill,),
          Positioned(
            top: 30.h,
            left: 8.w,
            child: Container(
            height: 26.h,
            width: 85.w,
            padding: EdgeInsets.symmetric(
              horizontal: 2.w,
              vertical: 2.h
            ),
            decoration: BoxDecoration(
              color: Color(0xffFB0202),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 2.h,
                ),
                CircleAvatar(
                  radius: 3.h,
                  backgroundColor: Color(0xffFFFFFF),
                  child: Image.asset('assets/icons/za1.png',
                    height: 2.3.h,
                    ) ,
                ),
                SizedBox(
                  height: 2.h,
                ),
                text_widget('Delete Service',
                            fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffFFFFFF)),
                          SizedBox(
                  height: 1.h,
                ),
                text_widget('Are you sure to want delete this product',
                            fontSize: 12.sp,
                          fontWeight: FontWeight.w300,
                          color: Color(0xffFFFFFF)),
                          SizedBox(
                          height: 3.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              onPress(
                                ontap: (){
                                  Get.back();
                                },
                                child: Container(
                                  height: 4.h,
                                  width: 35.w,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    border: Border.all(
                                    color: Color(0xffFFFFFF)
                                    ),
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  alignment: Alignment.center,
                                  child: text_widget('Cancel',
                                                            fontSize: 14.sp,
                                                          fontWeight: FontWeight.bold,
                                                          color: Color(0xffFFFFFF)),
                                ),
                              ),
                              SizedBox(
                                width: 3.w,
                              ),
                              Container(
                                height: 4.h,
                                width: 35.w,
                                decoration: BoxDecoration(
                                  color: Color(0xffFFFFFF),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                alignment: Alignment.center,
                                child: text_widget('Delete',
                            fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffFB0202)),
                              )
                            ],
                          )
              ],
            ),
          ))
        ],
      ),
    );
  }
}


class ChangePage extends StatelessWidget {
  const ChangePage({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 0
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          
          Spacer(),
            Container(
            height: 27.h,
            width: 85.w,
            padding: EdgeInsets.symmetric(
              horizontal: 2.w,
              vertical: 2.h
            ),
            decoration: BoxDecoration(
              color: Color(0xffFB0202),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 2.h,
                ),
                CircleAvatar(
                  radius: 3.h,
                  backgroundColor: Color(0xffFFFFFF),
                  child: Image.asset('assets/icons/za3.png',
                    height: 2.3.h,
                    ) ,
                ),
                SizedBox(
                  height: 1.5.h,
                ),
                text_widget('Change Successfully',
                            fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffFFFFFF)),
                          SizedBox(
                  height: 1.h,
                ),
                text_widget('Your Password Has Been Change Successfully',
                            fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.center,
                          color: Color(0xffFFFFFF)),
                          SizedBox(
                          height: 2.h,
                          ), 
                        onPress(
                          ontap: (){
                            Get.offAll(LoginPage());
                          },
                            child: Container(
                                  height: 5.h,
                                  width: 72.w,
                                  decoration: BoxDecoration(
                                    color: Color(0xffFFFFFF),
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  alignment: Alignment.center,
                                  child: text_widget('Back to Login',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: Color(0xffFB0202)),
                                ),
                          )
              ],
            ),
          ),
          Spacer(),

          ],
        ),
      ),
    );
  }
}


class PlanEnd extends StatelessWidget {
  const PlanEnd({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 0
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
           Spacer(),
              Container(
              height: 27.h,
              width: 85.w,
              padding: EdgeInsets.symmetric(
                horizontal: 2.w,
                vertical: 2.h
              ),
              decoration: BoxDecoration(
                color: Color(0xffFB0202),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 2.h,
                  ),
                  Image.asset('assets/images/plan.png',
                    height: 4.h,
                    ),
                  SizedBox(
                    height: 1.5.h,
                  ),
                  text_widget('Your Free Plan Ended  ',
                              fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Color(0xffFFFFFF)),
                            SizedBox(
                    height: 1.h,
                  ),
                  text_widget('if you want Create more Service see our Plain ',
                              fontSize: 12.sp,
                            fontWeight: FontWeight.w300,
                            textAlign: TextAlign.center,
                            color: Color(0xffFFFFFF)),
                            SizedBox(
                            height: 2.h,
                            ), 
                            onPress(
                              ontap: (){
                                Get.to(SubscriptionPage());
                              },
                              child: Container(
                                    height: 5.h,
                                    width: 72.w,
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFFFFF),
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    alignment: Alignment.center,
                                    child: text_widget('See Plan',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: Color(0xffFB0202)),
                                  ),
                            )
                ],
              ),
            ),
           Spacer(),
        
            ],
          ),
        ),
      ),
    );
  }
}



class SubmitPage extends StatefulWidget {
  const SubmitPage({super.key});

  @override
  State<SubmitPage> createState() => _SubmitPageState();
}

class _SubmitPageState extends State<SubmitPage> {
   @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 2), () async {
      // currentUser.id == ''
      //     ? Get.offAll(LoginPage())
      //     : await Get.find<AuthController>().checkEmailVarification() == false
      //         ? Get.offAll(EmailVerify())
      //         : Get.offAll(UserDrawer());
     userType==1?Get.offAll(UserDrawer()):userType==2?Get.offAll(VendorHome()):null;
    });
  }
      
  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        Image.asset('assets/icons/za.png',
        fit: BoxFit.fill,),
        Positioned.fill(
    
          // left: 8.w,
          child: Align(
            child: Container(
            // height: 23.h,
            // width: 85.w,
            padding: EdgeInsets.symmetric(
              horizontal: 2.w,
              vertical: 2.h
            ),
            decoration: BoxDecoration(
              color: Color(0xffFB0202),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 2.h,
                ),
                CircleAvatar(
                  radius: 3.h,
                  backgroundColor: Color(0xffFFFFFF),
                  child: Image.asset('assets/icons/za3.png',
                    height: 2.3.h,
                    ) ,
                ),
                SizedBox(
                  height: 1.5.h,
                ),
                text_widget('Submit Successfully',
                            fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xffFFFFFF)),
                          SizedBox(
                  height: 1.h,
                ),
                text_widget('Your document have been submit successfully it will take 24-48 hour \nfor approve.',
                            fontSize: 12.5.sp,
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.center,
                          color: Color(0xffFFFFFF)),
                          SizedBox(
                          height: 3.h,
                          ), 
              ],
            ),
                    ),
          ))
      ],
    );
  }
}