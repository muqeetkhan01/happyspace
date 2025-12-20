
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/chat/chat_page.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../widget/txt_field.dart';

class InboxPageMobile extends StatefulWidget {
  const InboxPageMobile({super.key});

  @override
  State<InboxPageMobile> createState() => _InboxPageMobileState();
}

class _InboxPageMobileState extends State<InboxPageMobile> {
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
              "Inbox",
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
                    textFieldWithPrefixSuffuxIconAndHintText(
                                                  'Search...',
                                                  isEmail: true,
                                  
                                                  fillColor: Colors.white,
                                                  mainTxtColor: Colors.black,
                                                  radius: 40,
                                                  padd: 16,
                                                  isPrefix: true,
                                                  prefixIcon: "assets/icons/s1.png",
                                                  //bColor: MyColors.primary2,
                                                  hintColor: Colors.black54,
                                                 
                                                  pColor: MyColors.primary1,
                                                ),
          SizedBox(height: 2.h),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 1.h),
                            ...List.generate(4, (index) {
                              return onPress(
                                ontap: () {
                                  Get.to(const ChatScreenView(isBot: false));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 14.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            children: [
                                              Image.asset(
                                                "assets/icons/dp.png",
                                                height: 5.3.h,
                                              ),
                                              Positioned.fill(
                                                child: Align(
                                                  alignment:
                                                      Alignment.bottomRight,
                                                  child: CircleAvatar(
                                                    radius: 0.46.h,
                                                    backgroundColor:
                                                        Colors.green,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(width: 2.6.w),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                text_widget(
                                                  "Phoenix Baker".tr,
                                                  fontSize: 16.4.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                SizedBox(height: 0.5.h),
                                                text_widget(
                                                  "Hey Olivia, Katherine sent me over the latest doc. I just have a quick question about the..."
                                                      .tr,
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w400,
                                                  maxline: 1,
                                                ),
                                              ],
                                            ),
                                          ),
                                          // Spacer(),
                                          Column(
                                            children: [
                                              text_widget(
                                                "10:41AM".tr,
                                                fontSize: 13.sp,
                                                color: const Color(0xff787878),
                                                fontWeight: FontWeight.w400,
                                              ),
                                              SizedBox(height: 2.3.h),
                                              CircleAvatar(
                                                radius: 0.8.h,
                                                backgroundColor: MyColors.primary,
                                                child: text_widget("2",
                                                color: Colors.white,
                                                fontSize: 12.sp,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: 1.h),
                                      Divider(color: Colors.grey.shade200),
                                      SizedBox(height: 1.h),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 15.h),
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



class InboxPageMobile1 extends StatefulWidget {
  const InboxPageMobile1({super.key});

  @override
  State<InboxPageMobile1> createState() => _InboxPageMobile1State();
}

class _InboxPageMobile1State extends State<InboxPageMobile1> {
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
              "Inbox",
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
                    textFieldWithPrefixSuffuxIconAndHintText(
                                                  'Search...',
                                                  isEmail: true,
                                  
                                                  fillColor: Colors.white,
                                                  mainTxtColor: Colors.black,
                                                  radius: 40,
                                                  padd: 16,
                                                  isPrefix: true,
                                                  prefixIcon: "assets/icons/s1.png",
                                                  //bColor: MyColors.primary2,
                                                  hintColor: Colors.black54,
                                                 
                                                  pColor: MyColors.primary1,
                                                ),
          SizedBox(height: 2.h),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 1.h),
                            ...List.generate(4, (index) {
                              return onPress(
                                ontap: () {
                                  Get.to(const ChatScreenView1(isBot: true));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 14.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            children: [
                                              Image.asset(
                                                "assets/icons/dp.png",
                                                height: 5.3.h,
                                              ),
                                              Positioned.fill(
                                                child: Align(
                                                  alignment:
                                                      Alignment.bottomRight,
                                                  child: CircleAvatar(
                                                    radius: 0.46.h,
                                                    backgroundColor:
                                                        Colors.green,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(width: 2.6.w),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                text_widget(
                                                  "Phoenix Baker".tr,
                                                  fontSize: 16.4.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                SizedBox(height: 0.5.h),
                                                text_widget(
                                                  "Hey Olivia, Katherine sent me over the latest doc. I just have a quick question about the..."
                                                      .tr,
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w400,
                                                  maxline: 1,
                                                ),
                                              ],
                                            ),
                                          ),
                                          // Spacer(),
                                          Column(
                                            children: [
                                              text_widget(
                                                "10:41AM".tr,
                                                fontSize: 13.sp,
                                                color: const Color(0xff787878),
                                                fontWeight: FontWeight.w400,
                                              ),
                                              SizedBox(height: 2.3.h),
                                              CircleAvatar(
                                                radius: 0.8.h,
                                                backgroundColor: MyColors.primary,
                                                child: text_widget("2",
                                                color: Colors.white,
                                                fontSize: 12.sp,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: 1.h),
                                      Divider(color: Colors.grey.shade200),
                                      SizedBox(height: 1.h),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 15.h),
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
