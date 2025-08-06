import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/chat/chat_page.dart';
import 'package:happyspace/page/user/service_Detail.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../widget/ontap.dart';

class MyBookings extends StatefulWidget {
  const MyBookings({
    super.key,
  });

  @override
  State<MyBookings> createState() => _MyBookingsState();
}

class _MyBookingsState extends State<MyBookings> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  DiamondMenuIcon(
                    icon: Remix.arrow_left_s_line,
                    clr: MyColors.primary,
                    clr1: MyColors.white,
                  ),
                  const Spacer(),
                  text_widget(
                    "My Booking",
                    fontWeight: FontWeight.bold,
                    fontSize: 18.5.sp,
                  ),

                  const Spacer(),

                  SizedBox(width: 8.w),
                  // SizedBox(width: 2.w,),
                  // Image.asset("assets/icons/setting.png",height: 2.5.h,),
                ],
              ),
              SizedBox(height: 3.h),
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //  SizedBox(height: 4.h),
                    Row(
                      children: [
                        Expanded(
                          child: onPress(
                            ontap: () {
                              setState(() {
                                selectedIndex = 0;
                              });
                            },
                            child: Column(
                              children: [
                                text_widget(
                                  "Previews",
                                  color: selectedIndex == 0
                                      ? MyColors.primary
                                      : Colors.black,
                                  fontSize: 15.5.sp,
                                  fontWeight: selectedIndex == 0
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                                SizedBox(height: 1.h),
                                Container(
                                  height: 0.2.h,
                                  color: selectedIndex == 0
                                      ? MyColors.primary
                                      : Colors.transparent,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: onPress(
                            ontap: () {
                              setState(() {
                                selectedIndex = 1;
                              });
                            },
                            child: Column(
                              children: [
                                text_widget(
                                  "Ongoing",
                                  color: selectedIndex == 1
                                      ? MyColors.primary
                                      : Colors.black,
                                  fontSize: 15.5.sp,
                                  fontWeight: selectedIndex == 1
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                                SizedBox(height: 1.h),
                                Container(
                                  height: 0.2.h,
                                  color: selectedIndex == 1
                                      ? MyColors.primary
                                      : Colors.transparent,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 3.h),
                    ...List.generate(4, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 18.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xffF3F3F3),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(13.0),
                            child: Row(
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Image.asset(
                                      "assets/images/simg.png",
                                      height: 16.h,
                                      width: 16.h,
                                      fit: BoxFit.cover,
                                    )),
                                SizedBox(width: 3.w),
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        text_widget(
                                          "Cleaner",
                                          fontWeight: FontWeight.w600,
                                          fontSize: 18.sp,
                                        ),
                                        const Spacer(),
                                        const BookingStatusBadge(
                                            status: 'Completed'),
                                      ],
                                    ),
                                    SizedBox(height: 1.h),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/icons/user.png",
                                          height: 1.6.h,
                                        ),
                                        SizedBox(width: 1.4.w),
                                        text_widget(
                                          "Wada Warren",
                                          fontSize: 13.8.sp,
                                          color: const Color(0xff1E1E1E)
                                              .withOpacity(0.69),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 1.h),
                                    text_widget(
                                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum is simply dummy text of the printing .",
                                      fontSize: 11.2.sp,
                                      color: const Color(0xff1E1E1E)
                                          .withOpacity(0.69),
                                      fontWeight: FontWeight.w400,
                                    ),
                                    SizedBox(height: 2.h),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: gradientButton("Message",
                                              font: 12.5,
                                              txtColor: MyColors.white,
                                              ontap: () {
                                            Get.to(const ChatScreenView(
                                                isBot: false));
                                          },
                                              width: 90,
                                              height: 3.2,
                                              radius: BorderRadius.circular(40),
                                              isColor: true,
                                              clr: MyColors.primary),
                                        ),
                                        selectedIndex == 1
                                            ? const SizedBox()
                                            : SizedBox(width: 1.w),
                                        selectedIndex == 1
                                            ? const SizedBox()
                                            : Expanded(
                                                child: gradientButton(
                                                    "Write Review",
                                                    font: 12.5,
                                                    txtColor: MyColors.primary,
                                                    ontap: () {},
                                                    width: 90,
                                                    height: 3.2,
                                                    radius:
                                                        BorderRadius.circular(
                                                            40),
                                                    isColor: false,
                                                    clr: MyColors.white),
                                              ),
                                      ],
                                    ),
                                  ],
                                ))
                              ],
                            ),
                          ),
                        ),
                      );
                    })
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}

class BookingStatusBadge extends StatelessWidget {
  final String status;

  const BookingStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final Map<String, Color> bgColorMap = {
      'Completed': const Color(0xFFFFFAE6),
      'Pending': const Color(0xFFE6F0FF),
      'Cancelled': const Color(0xFFFFE6E6),
      'In Progress': const Color(0xFFE6FFF2),
    };

    final Map<String, Color> textColorMap = {
      'Completed': Colors.orange,
      'Pending': Colors.blue,
      'Cancelled': Colors.red,
      'In Progress': Colors.green,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: bgColorMap[status] ?? Colors.grey.shade200,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColorMap[status] ?? Colors.grey,
          fontSize: 10,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
