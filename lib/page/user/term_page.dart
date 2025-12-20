import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class TermsConditionPage extends StatelessWidget {
  const TermsConditionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
                       appBar: AppBar(
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          leadingWidth: 0,
          title: Row(
            children: [
              DiamondMenuIcon(
                icon: Remix.arrow_left_s_line,
                clr: MyColors.primary,
                clr1: MyColors.white,
                onPressed: () {
                  Get.back();
                },
              ),
              const Spacer(),
              text_widget(
            'Terms and condition',
                fontSize: 19.5.sp,
                fontWeight: FontWeight.w600,
              ),
              const Spacer(),
              //  PopupMenuButton<String>(
              //       color: MyColors.white,
              //       offset: Offset(2, 40),
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadiusGeometry.circular(12)
              //       ),
              //       icon:Image.asset("assets/icons/more.png",height: 2.6.h,),
              //       onSelected: (value) {
              //         // Handle menu actions
              //       },
              //       itemBuilder: (context) => [
              //          PopupMenuItem(

              //           value: "edit", child: Row(children: [Icon(Icons.edit, color: Colors.green), SizedBox(width: 8), text_widget("Edit",fontSize: 14.sp,)])),
              //      PopupMenuDivider(),
              //          PopupMenuItem(value: "delete", child: Row(children: [Icon(Icons.delete, color: Colors.red), SizedBox(width: 8), text_widget("Delete",fontSize: 14.sp,)])),
              //       ],
              //     ),
     
              SizedBox(width: 2.w),
            ],
          ),
          centerTitle: true,
        ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 22
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                text_widget("'Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry. Lorem Ipsum has been the industry's \nstandard dummy text ever since the 1500s, when an unknown \nprinter took a galley of type and scrambled it to make a type \nspecimen book. It has survived not only five centuries'",
                                  fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                textAlign: TextAlign.start,
                                color: const Color(0xff696969)),
                                SizedBox(
                  height: 2.h,
                ),
                text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry. Lorem Ipsum has been the industry\'s \nstandard dummy text ever since the 1500s, when an unknown \nprinter took a galley of type and scrambled it to make a type \nspecimen book. It has survived not only five centuries',
                                  fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                textAlign: TextAlign.start,
                                color: const Color(0xff696969)),
                                SizedBox(
                                  height: 4.h,
                                ),
                                Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('1.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('2.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('3.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem  Ipsum  is  simply  dummy  text of the printing and \ntypesetting industry.  Lorem Ipsum has been the industry\'s \nstandard dummy text ever since',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('4.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.  Lorem Ipsum has been the industry\'s \nstandard dummy.',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('5.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('6.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('7.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.  Lorem Ipsum has been the industry\'s \nstandard dummy text ever since',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('8.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.  Lorem Ipsum has been the industry\'s \nstandard dummy.',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ),
                                SizedBox(
                                height: 2.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget('9.',
                                      fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xffFB0202)),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    text_widget('Lorem Ipsum is simply dummy text of the printing and \ntypesetting industry.',
                                      fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    textAlign: TextAlign.start,
                                    color: const Color(0xff696969)),
                                  ],
                                ), 
          ],
        ),
      ),
    );
  }
}