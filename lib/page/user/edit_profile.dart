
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

class EditProfileUser extends StatefulWidget {
  const EditProfileUser({super.key});

  @override
  State<EditProfileUser> createState() => _EditProfileUserState();
}

class _EditProfileUserState extends State<EditProfileUser> {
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
          Spacer(),
            text_widget(
              "Edit Profile",
              fontSize: 19.5.sp,
              fontWeight: FontWeight.w600,
            ),
          Spacer(),
          CircleAvatar(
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
                child: Image.asset("assets/icons/ep1.png",height: 12.h,),
              ),
              SizedBox(height: 1.5.h),
              Center(child: text_widget("Irene foks",
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
              )),
              SizedBox(height: .5.h),
              Center(child: text_widget("Cleaner",
             color: Colors.grey,
              fontSize: 14.sp,
              )),
              SizedBox(height: 6.h),
               text_widget("Name",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black),
                                        SizedBox(height: 0.8.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                          "John Doe",
                                          bColor: Colors.transparent,
                                          isSuffix: true,
                                          suffixIcon: "assets/icons/pen.png",

                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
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
                                          bColor: Colors.transparent,
                                          isSuffix: true,
                                          suffixIcon: "assets/icons/pen.png",

                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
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
                                          bColor: Colors.transparent,
                                          isSuffix: true,
                                          suffixIcon: "assets/icons/pen.png",

                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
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
                                          bColor: Colors.transparent,
                                          isSuffix: true,
                                          suffixIcon: "assets/icons/pen.png",

                                          radius: 12,
                                          hintColor: Color(0xff6B6B6B),
                                          fillColor: Color(0xffF8F8F8),
                                        ),
                                        
                                        SizedBox(height: 8.h),
                                         gradientButton("Save Changes",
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
