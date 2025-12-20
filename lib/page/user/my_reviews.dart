import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';



class MyReviewPage extends StatefulWidget {
  const MyReviewPage({super.key});

  @override
  State<MyReviewPage> createState() => _MyReviewPageState();
}

class _MyReviewPageState extends State<MyReviewPage> {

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
                "My Reviews",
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
                height: 3.h,
              ),
              Container(
                width: Get.width,
                 decoration: BoxDecoration(
                   color: const Color(0xffF8F8F8),
                   borderRadius: BorderRadius.circular(14)
                 ),
                 child: Padding(
                   padding: const EdgeInsets.all(18.0),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                         children: [
                           Image.asset("assets/images/iim.png",height: 4.h,),
                         SizedBox(width: 3.w),
                         text_widget("John Doe",
                         fontSize: 15.6.sp,
                         fontWeight: FontWeight.w600,
                         )
                         ],
                       ),
                       SizedBox(height: 1.5.h),
                       Row(
                        children: [
                          Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                                                                  SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                                                                    SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                                                                  SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                        ],
                       ),
                       SizedBox(height: 1.5.h),
                       text_widget("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum is simply dummy text of the printing and typesetting industry",
                       fontSize: 14.sp,
                       fontWeight: FontWeight.w300,
                       color: Colors.black87
                       ),
                     ],
                   ),
                 ),
               ),
                SizedBox(
                height: 3.h,
              ),
              Container(
                width: Get.width,
                 decoration: BoxDecoration(
                   color: const Color(0xffF8F8F8),
                   borderRadius: BorderRadius.circular(14)
                 ),
                 child: Padding(
                   padding: const EdgeInsets.all(18.0),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                         children: [
                           Image.asset("assets/images/iim.png",height: 4.h,),
                         SizedBox(width: 3.w),
                         text_widget("John Doe",
                         fontSize: 15.6.sp,
                         fontWeight: FontWeight.w600,
                         )
                         ],
                       ),
                       SizedBox(height: 1.5.h),
                       Row(
                        children: [
                          Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                                                                  SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                                                                    SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                                                                  SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 1.8.h,
                                                                  ),
                        ],
                       ),
                       SizedBox(height: 1.5.h),
                       text_widget("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum is simply dummy text of the printing and typesetting industry",
                       fontSize: 14.sp,
                       fontWeight: FontWeight.w300,
                       color: Colors.black87
                       ),
                     ],
                   ),
                 ),
               ),
           
             ],
          ),
        ),
      ),
    );
  }
}