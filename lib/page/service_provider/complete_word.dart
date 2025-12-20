import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class CompleteWorkPage extends StatelessWidget {
  const CompleteWorkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
                "Completed Work",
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
          vertical: 0,
        ),
        child: Column(
          children: [
         SizedBox(height: 3.h),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 4.w,
                vertical: 2.h
              ),
              height: 8.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget('Irene foks',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff23496B)),
                            Row(
                              children: [
                                text_widget('Completed',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff59C36A)),
                                text_widget(' 10 January 2022',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff23496B)),
                              ],
                            ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                  height: 4.h,
                  width: 9.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xffFB0202),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child:  Image.asset('assets/icons/za10.png',
                      height: 2.h,
                      ),
                ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 4.w,
                vertical: 2.h
              ),
              height: 8.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget('Irene foks',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff23496B)),
                            Row(
                              children: [
                                text_widget('Completed',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff59C36A)),
                                text_widget(' 10 January 2022',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff23496B)),
                              ],
                            ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                  height: 4.h,
                  width: 9.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xffFB0202),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child:  Image.asset('assets/icons/za10.png',
                      height: 2.h,
                      ),
                ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 4.w,
                vertical: 2.h
              ),
              height: 8.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget('Irene foks',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff23496B)),
                            Row(
                              children: [
                                text_widget('Completed',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff59C36A)),
                                text_widget(' 10 January 2022',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff23496B)),
                              ],
                            ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                  height: 4.h,
                  width: 9.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xffFB0202),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child:  Image.asset('assets/icons/za10.png',
                      height: 2.h,
                      ),
                ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 4.w,
                vertical: 2.h
              ),
              height: 8.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget('Irene foks',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff23496B)),
                            Row(
                              children: [
                                text_widget('Completed',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff59C36A)),
                                text_widget(' 10 January 2022',
                                  fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff23496B)),
                              ],
                            ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                  height: 4.h,
                  width: 9.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xffFB0202),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child:  Image.asset('assets/icons/za10.png',
                      height: 2.h,
                      ),
                ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}