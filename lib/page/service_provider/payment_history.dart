import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class PaymentHistoryPage extends StatelessWidget {
  const PaymentHistoryPage({super.key});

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
                "Payment History",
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
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              SizedBox(
                height: 2.h,
              ),
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  height: 3.h,
                  width: 35.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xffFFD040),
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child:text_widget('5 Mar 2022  -  5 Mar 2023',
                                  fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xffFFFFFF)), 
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal:3,
                  vertical: 1.7.h
                ),
                height: 8.h,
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
                    backgroundColor: const Color(0xffF5F5F5),
                    child: Image.asset('assets/icons/za11.png',
                        height: 2.3.h,
                        ) ,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        text_widget('Apple',
                                fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff000000)),
                              const SizedBox(
                                height: 4,
                              ),
                              text_widget('Dec 12 2021 at 10:00 pm',
                                fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff525252)),
                      ],
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                        text_widget('\$45',
                                fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffFB0202)),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}