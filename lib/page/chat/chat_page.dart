

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ChatScreenView extends StatefulWidget {
  final bool isBot;
  const ChatScreenView({super.key, required this.isBot});

  @override
  State<ChatScreenView> createState() => _ChatScreenViewState();
}

class _ChatScreenViewState extends State<ChatScreenView> {
  int currentPage = 0;
  final DateTime _selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
      backgroundColor: Colors.white,
     
      appBar:  AppBar( foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 0,
        // leading: 
        title: Row(
          children: [
             DiamondMenuIcon(icon: Remix.arrow_left_s_line,clr: MyColors.primary,
                            clr1: MyColors.white,
                            ),
           SizedBox(width:3.4.w),

           Image.asset("assets/icons/dp.png",height: 6.2.h,),
           SizedBox(width:3.4.w),
           Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               text_widget(
              "Adamas",
              fontSize: 16.8.sp,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 0.5.h),
            text_widget(
              "Online",
              fontSize: 13.8.sp,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
            ],
           )
          ],
        ),
        centerTitle: false,
       
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: textFieldWithPrefixSuffuxIconAndHintText(
                'Type message here....'.tr,
                isEmail: true,

                fillColor: MyColors.primary.withOpacity(0.14),
                mainTxtColor: Colors.black,
                radius: 40,
                padd: 14,
                bColor: Colors.transparent,
                isPrefix: true,
                prefixIcon: "assets/icons/ink.png",
           
                // line: ,
                // isSuffix: true,
                // suffixIcon: "assets/ext/sm.png",

                // bColor: Color(0xffA2A2A2),
                hintColor: Colors.black,

                pColor: MyColors.primary,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            // Icon(Remix.send_plane_2_fill,size: 4.h,color: MyColors.primary,)
          Stack(
            children: [
              Image.asset("assets/icons/send.png",height: 5.h,color: MyColors.primary,),
              Positioned.fill(child: Align(
                child: Image.asset("assets/icons/see.png",height: 2.h,color: MyColors.white,),
              ))
            ],
          )
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 3.h),


          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                
                  Align(
                      alignment: Alignment.bottomCenter,
                      child: ChatScreen(
                        isBot: widget.isBot,
                      )),
                ],
              ),
            ),
          ))
        ],
      ),
    ));
  }
}

class ChatScreen extends StatelessWidget {
  final bool isBot;
  ChatScreen({super.key, required this.isBot});

  final List<Map<String, String>> messages = [
    {
      'sender': 'bot',
      'text':
          'Recuerda que los adjetivos van después del sustantivo en español.'
    },
    {
      'sender': 'user',
      'text':
          'Recuerda que los adjetivos van después del sustantivo en español.'
    },
    {
      'sender': 'bot',
      'text':
          'Recuerda que los adjetivos van después del sustantivo en español.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8.0,
      ),
      child: Column(
        children: [
          ...List.generate(
            messages.length,
            (index) {
              final message = messages[index];
              final isBot = message['sender'] == 'bot';
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Align(
                  alignment:
                      isBot ? Alignment.centerLeft : Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment:
                        isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     
                      SizedBox(width: 2.w),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: isBot
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color:isBot? MyColors.primary:Colors.transparent,
                                border: Border.all(
                                  color: Colors.grey.shade300
                                ),
                                borderRadius:isBot? const BorderRadius.only(
                                  topLeft: Radius.circular(22),
                                  topRight: Radius.circular(22),
                                  bottomLeft: Radius.circular(22),
                                  // bottomRight: Radius.circular(12),
                                  ):const BorderRadius.only(
                                  topLeft: Radius.circular(22),
                                  topRight: Radius.circular(22),
                                  // bottomLeft: Radius.circular(22),
                                  bottomRight: Radius.circular(12),
                                  ),
                              ),
                              child: Text(
                                message['text']!.tr,
                                style: TextStyle(color:
                                isBot?
                                 Colors.white:Colors.black),
                              ),
                            ),
                            text_widget(
                              "10 min AGO",
                              fontSize: 12.sp,
                            )
                          ],
                        ),
                      ),
                      if (!isBot) SizedBox(width: 2.w),
                      // if (!isBot)
                      //   Image.asset("assets/ext/read.png",height: 1.4.h,)
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}




class ChatScreenView1 extends StatefulWidget {
  final bool isBot;
  const ChatScreenView1({super.key, required this.isBot});

  @override
  State<ChatScreenView1> createState() => _ChatScreenView1State();
}

class _ChatScreenView1State extends State<ChatScreenView1> {
  int currentPage = 0;
  final DateTime _selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
      backgroundColor: Colors.white,
     
      appBar:  AppBar( foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 0,
        // leading: 
        title: Row(
          children: [
             DiamondMenuIcon(icon: Remix.arrow_left_s_line,clr: MyColors.primary,
                            clr1: MyColors.white,
                            ),
           SizedBox(width:3.4.w),

           Image.asset("assets/icons/dp.png",height: 6.2.h,),
           SizedBox(width:3.4.w),
           Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               text_widget(
              "Adamas",
              fontSize: 16.8.sp,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 0.5.h),
            text_widget(
              "Online",
              fontSize: 13.8.sp,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
            ],
           )
          ],
        ),
        centerTitle: false,
       
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: textFieldWithPrefixSuffuxIconAndHintText(
                'Type message here....'.tr,
                isEmail: true,

                fillColor: MyColors.primary.withOpacity(0.14),
                mainTxtColor: Colors.black,
                radius: 40,
                padd: 14,
                bColor: Colors.transparent,
                isPrefix: true,
                prefixIcon: "assets/icons/ink.png",
           
                // line: ,
                // isSuffix: true,
                // suffixIcon: "assets/ext/sm.png",

                // bColor: Color(0xffA2A2A2),
                hintColor: Colors.black,

                pColor: MyColors.primary,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            // Icon(Remix.send_plane_2_fill,size: 4.h,color: MyColors.primary,)
          Stack(
            children: [
              Image.asset("assets/icons/send.png",height: 5.h,color: MyColors.primary,),
              Positioned.fill(child: Align(
                child: Image.asset("assets/icons/see.png",height: 2.h,color: MyColors.white,),
              ))
            ],
          )
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 3.h),
     widget.isBot==false?const SizedBox():     Container(
            width: Get.width,
            margin: const EdgeInsets.only(left: 22,right: 22),
            decoration: BoxDecoration(
              border: Border.all(
                color: MyColors.primary,
              ),
              color: const Color(0xffF8F8F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text_widget("Time and date",
                  color: MyColors.primary,
                  fontSize: 17.5.sp,
                  fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 1.5.h),
                  Row(
                    children: [
                      Image.asset("assets/icons/date.png",height: 1.8.h),
                      SizedBox(width: 3.w),
                      text_widget("Firday - May 27, 2022",
                      fontSize: 14.sp,
                      ),
                    ],
                  ),
                  SizedBox(height: 1.5.h),
                  Row(
                    children: [
                      Image.asset("assets/icons/time.png",height: 1.8.h),
                      SizedBox(width: 3.w),
                      text_widget("9.30 am",
                      fontSize: 14.sp,
                      ),
                    ],
                  ),
                  SizedBox(height: 1.5.h),
                  text_widget("Cleaner",
                  color: MyColors.primary,
                  fontSize: 16.5.sp,
                  fontWeight: FontWeight.bold,
                  ),

                ],
              ),
            ),
          ),
          SizedBox(height: 3.h),

          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                
                  Align(
                      alignment: Alignment.bottomCenter,
                      child: ChatScreen(
                        isBot: widget.isBot,
                      )),
                ],
              ),
            ),
          ))
        ],
      ),
    ));
  }
}