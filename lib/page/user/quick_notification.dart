import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/chat/chat_page.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class QuickNotificationPage extends StatelessWidget {
  const QuickNotificationPage({super.key});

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
                "Quick Notification",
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

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 0
          ),
          child: Column(
            children: [
              SizedBox(height: 3.h),
          
                  Container(
                    // height: 22.h,
                    width: 100.w,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffF8F8F8),
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset('assets/icons/za5.png',
                            height: 4.5.h,
                            ),
                            SizedBox(
                        width: 2.w,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text_widget('Terry Peterson',
                                        fontSize: 15.sp,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xff1E1E1E)),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      text_widget('15 January 2022  |  11:00 AM',
                                        fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xffC5C5C5)),
                        ],
                      ),
                          ],
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        text_widget('Clean',
                                        fontSize: 13.4.sp,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xffFB0202)),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      text_widget('Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.',
                                        fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      textAlign: TextAlign.start,
                                      color: const Color(0xffB5B5BB)),
                                      SizedBox(
                                        height: 1.5.h,
                                      ),
                                      onPress(
                                        ontap: (){
                                   Get.to(const ChatScreenView1(isBot: true));
                                        },
                                        child: Container(
                                          height: 4.4.h,
                                          width: 100.w,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: const Color(0xffFB0202),
                                            borderRadius: BorderRadius.circular(22)
                                          ),
                                          child:text_widget('Chat',
                                          fontSize: 15.sp,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xffFFFFFF)),
                                        ),
                                      ),
                                       SizedBox(
                          height: 1.h,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                                        height: 3.h,
                                      ),
               Container(
                    // height: 22.h,
                    width: 100.w,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffF8F8F8),
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset('assets/icons/za5.png',
                            height: 4.5.h,
                            ),
                            SizedBox(
                        width: 2.w,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text_widget('Terry Peterson',
                                        fontSize: 15.sp,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xff1E1E1E)),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      text_widget('15 January 2022  |  11:00 AM',
                                        fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xffC5C5C5)),
                        ],
                      ),
                          ],
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        text_widget('Clean',
                                        fontSize: 13.4.sp,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xffFB0202)),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      text_widget('Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.',
                                        fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      textAlign: TextAlign.start,
                                      color: const Color(0xffB5B5BB)),
                                      SizedBox(
                                        height: 1.5.h,
                                      ),
                                        onPress(
                                        ontap: (){
                                      Get.to(const ChatScreenView1(isBot: true));
                                        },
                                        child: Container(
                                          height: 4.4.h,
                                          width: 100.w,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: const Color(0xffFB0202),
                                            borderRadius: BorderRadius.circular(22)
                                          ),
                                          child:text_widget('Chat',
                                          fontSize: 15.sp,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xffFFFFFF)),
                                        ),
                                      ),
                                                      SizedBox(
                          height: 1.h,
                        ),
                      ],
                    ),
                  ),   SizedBox(
                                        height: 13.h,
                                      ),
           
            ],
          ),
        ),
      ),
    );
  }
}