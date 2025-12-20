import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/user/service_Detail.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/pop.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../widget/ontap.dart';
class ServiceView extends StatefulWidget {
  final String title;
  const ServiceView({super.key, required this.title});

  @override
  State<ServiceView> createState() => _ServiceViewState();
}

class _ServiceViewState extends State<ServiceView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Row(
                          children: [
                            DiamondMenuIcon(icon: Remix.arrow_left_s_line,clr: MyColors.primary,
                            clr1: MyColors.white,
                            ),
                            const Spacer(),
                            text_widget(widget.title,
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
                            child: GridView.count(
                              crossAxisCount: 2, // 3 columns
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              childAspectRatio: 0.833,
                            
                              children: List.generate(5, (index) {
                             
                              return      
                                        
                                         onPress(
                                          ontap: (){
                                            Get.to(const ServiceDetail());
                                          },
                                           child: Padding(
                                            padding: const EdgeInsets.all(
                                              8.0,
                                            ),
                                            child: 
                                            index==3||index==4?onPress(
                                              ontap: (){
                                                Get.to(const PlanEnd());
                                              },
                                              child: Image.asset("assets/images/prem.png",
                                              height: Get.height,
                                              fit: BoxFit.cover,
                                              ),
                                            ):
                                            Container(
                                              decoration: BoxDecoration(
                                                color: const Color(0xffF8F8F8),
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  // Spacer(),
                                                  ClipRRect(
                                                    
                                                      borderRadius:  const BorderRadius.only(
                                                        topLeft: Radius.circular(18),
                                                        topRight: Radius.circular(18),
                                                      ),
                                                    child: Image.asset(
                                                      "assets/images/simg.png",
                                                      height: 13.h,
                                                      width: Get.width,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  // Spacer(),
                                              
                                              
                                                  Expanded(
                                                    child: Padding(
                                               padding: const EdgeInsets.symmetric(horizontal:8.0,vertical: 5),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Spacer(),
                                                          text_widget(
                                                            "Irene foks",
                                                            fontSize: 14.6.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                          const Spacer(),
                                                          text_widget("Cleaner",
                                                          fontSize: 13.sp,
                                                          color: Colors.black54
                                                          ),
                                                          const Spacer(),
                                                          Row(
                                                            children: [
                                                              Icon(Remix.star_fill,
                                                              color: const Color(0xffFFD040),
                                                              size: 1.3.h,
                                                              ),
                                                              SizedBox(width: 1.w),
                                                              text_widget("5.0",
                                                              fontSize: 12.5.sp,
                                                              ),
                                                              const Spacer(),
                                                              text_widget("\$18/hr",
                                                              color: MyColors.primary,
                                                              fontSize: 15.sp,
                                                              ),
                                                            ],
                                                          ),
                                                          const Spacer(),
                                                                                                      
                                                                                                      
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                                                                   ),
                                         
                                      );
                              }),
                            ),
                          ),
              
            ],
          ),
        ),
      ),
    );
  }
}