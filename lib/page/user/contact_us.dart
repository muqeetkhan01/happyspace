
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/chat/chat_page.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../widget/txt_field.dart';

class ContactUsPage extends StatefulWidget {
  const ContactUsPage({super.key});

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 0,
        title: Row(
          children: [
             DiamondMenuIcon(icon: Remix.arrow_left_s_line,clr: MyColors.primary,
                            clr1: MyColors.white,
                            ),
          const Spacer(),
            text_widget(
              "Contact us",
              fontSize: 19.5.sp,
              fontWeight: FontWeight.w600,
            ),
          const Spacer(),
          const CircleAvatar(
            backgroundColor: Colors.transparent,
          )

          ],
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          SizedBox(height: 2.h),
            

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22.0,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
             children: [
              Center(
                child: Image.asset("assets/icons/cont.png",height: 12.h,),
              ),
             
              SizedBox(height: 6.h),
               text_widget("Name",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "John Doe",
                                          bColor: Colors.transparent,
                                       

                                          radius: 12,
                                          hintColor: const Color(0xff6B6B6B),
                                          fillColor: const Color(0xffF8F8F8),
                                        ),
                                        SizedBox(height: 2.h),
                                         text_widget("Email",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "Johndeogh@gmail.com",
                                          bColor: Colors.transparent,
                                       

                                          radius: 12,
                                          hintColor: const Color(0xff6B6B6B),
                                          fillColor: const Color(0xffF8F8F8),
                                        ),
                                        SizedBox(height: 2.h),
                                          text_widget("Phone",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "+1 215 5645646",
                                          bColor: Colors.transparent,
                                       

                                          radius: 12,
                                          hintColor: const Color(0xff6B6B6B),
                                          fillColor: const Color(0xffF8F8F8),
                                        ),
                                        SizedBox(height: 2.h),
                                           text_widget("Message",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "Write",
                                          bColor: Colors.transparent,
                                          line: 6,
                                       

                                          radius: 12,
                                          hintColor: const Color(0xff6B6B6B),
                                          fillColor: const Color(0xffF8F8F8),
                                        ),
                                        
                                        SizedBox(height: 5.h),
                                         gradientButton("Submit",
                                            font: 16, txtColor: MyColors.white,
                                            ontap: () {
                                         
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
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
