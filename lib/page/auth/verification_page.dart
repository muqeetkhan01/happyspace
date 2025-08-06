import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/pop.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class VerificationPage extends StatelessWidget {
  const VerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Stack(
        children: [
          Image.asset('assets/icons/za.png',
          fit: BoxFit.fill,),
          Positioned(
            top: 23.h,
            left: 7.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                text_widget('Verification',
                                fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff1E1E1E)),
                              SizedBox(
                  height: 3,
                ),
                text_widget('Please Upload You ID For Personal Verification',
                            fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff8A8A8A)),
                          SizedBox(
                          height: 13.h,
                          ),
                          CircleAvatar(
                            radius: 9.h,
                            backgroundColor: Color(0xffF8F8F8),
                            child:Image.asset('assets/icons/za2.png',
                            height: 7.h,), 
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          text_widget(' Upload ID JPG or PDF Format',
                                fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1E1E1E)),
                              SizedBox(
                                height: 20.h,
                              ),
                              gradientButton("Submit",
                                            font: 16, txtColor: MyColors.white,
                                            ontap: () {
                                         Get.to(SubmitPage());
                                        },
                                            width: 90,
                                            height: 5.5,
                                            radius: BorderRadius.circular(40),
                                            isColor: true,
                                            clr: MyColors.primary),
              ],
            ),
                          )
        ],
      ),
    );
  }
}