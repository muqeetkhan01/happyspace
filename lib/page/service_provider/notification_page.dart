import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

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
                "Notifications",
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
            SizedBox(
              height: 4.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal:1,
                vertical: 1.7.h
              ),
              height: 9.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                CircleAvatar(
                  radius: 4.h,
                  backgroundColor: const Color(0xffFFFFFF),
                  child: Image.asset('assets/icons/za6.png',
                      height: 2.h,
                      ) ,
                ),
                SizedBox(
                  width: 1.w,
                ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [
                      text_widget('Password Update Succcessful',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff000000)),
                            const SizedBox(
                              height: 2,
                            ),
                            text_widget('Notify customers when a product is dropping',
                              fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff8F8F8F)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal:1,
                vertical: 1.7.h
              ),
              height: 9.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                CircleAvatar(
                  radius: 4.h,
                  backgroundColor: const Color(0xffFFFFFF),
                  child: Image.asset('assets/icons/za7.png',
                      height: 2.h,
                      ) ,
                ),
                SizedBox(
                  width: 1.w,
                ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [
                      text_widget('Account Setup Successful',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff000000)),
                            const SizedBox(
                              height: 2,
                            ),
                            text_widget('Notify customers when a product is dropping',
                              fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff8F8F8F)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal:1,
                vertical: 1.7.h
              ),
              height: 9.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                CircleAvatar(
                  radius: 4.h,
                  backgroundColor: const Color(0xffFFFFFF),
                  child: Image.asset('assets/icons/za8.png',
                      height: 1.7.h,
                      ) ,
                ),
                SizedBox(
                  width: 1.w,
                ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [
                      text_widget('Debit Card added Successfully',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff000000)),
                            const SizedBox(
                              height: 2,
                            ),
                            text_widget('Notify customers when a product is dropping',
                              fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff8F8F8F)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal:1,
                vertical: 1.7.h
              ),
              height: 9.h,
              width: 88.w,
              decoration: BoxDecoration(
                color: const Color(0xffF8F8F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                CircleAvatar(
                  radius: 4.h,
                  backgroundColor: const Color(0xffFFFFFF),
                  child: Image.asset('assets/icons/za6.png',
                      height: 2.h,
                      ) ,
                ),
                SizedBox(
                  width: 1.w,
                ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [
                      text_widget('Password Update Succcessful',
                              fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff000000)),
                            const SizedBox(
                              height: 2,
                            ),
                            text_widget('Notify customers when a product is dropping',
                              fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff8F8F8F)),
                    ],
                  ),
                ],
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}