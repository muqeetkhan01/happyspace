import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/user/my_reviews.dart';
import 'package:happyspace/page/user/service_Detail.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../widget/ontap.dart';
class ProfileView extends StatefulWidget {

  const ProfileView({super.key, });

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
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
                          
                            // SizedBox(width: 2.w,),
                            // Image.asset("assets/icons/setting.png",height: 2.5.h,),
                          ],
                        ),
                        SizedBox(height: 1.h),
           Expanded(child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset("assets/images/iim.png",
                height: 10.h,
                ),
              ),
              SizedBox(height: 1.2.h),
              Center(
                child: text_widget("Irene foks",
                                      fontSize: 18.sp,
                                    fontWeight: FontWeight.w600

                                      ),
              ),
              SizedBox(height: 1.2.h),
              text_widget("Irene is very competent in doing her job. he is the best worker who is very disciplined in  any case. She will do the job according to what you want.",
              fontSize: 13.5.sp,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w400,
              color: Colors.black54,
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  Expanded(child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xffFAFAFA),
                      borderRadius: BorderRadius.circular(14)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal:10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.3.h),
                      
                          
                          Image.asset("assets/icons/sp2.png",height: 2.6.h,),
                          SizedBox(height: 1.h),
                          text_widget("Reviews",
                          fontSize: 14.6.sp,
                          color: const Color(0xff23496B).withOpacity(0.50),
                          ),
                          SizedBox(height: 1.h),
                          text_widget("4.5",
                          fontSize: 14.6.sp,
                          color: const Color(0xff23496B),
                          ),
                          SizedBox(height: 1.3.h),
                      
                      
                        ],
                      ),
                    ),
                  )),
                  SizedBox(width: 2.w),
                    Expanded(child: Container(
                    decoration: BoxDecoration(
                      color: MyColors.primary,
                      borderRadius: BorderRadius.circular(14)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal:10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.3.h),
                      
                          
                          Image.asset("assets/icons/sp1.png",height: 2.6.h,),
                          SizedBox(height: 1.h),
                          text_widget("Jobs",
                          fontSize: 14.6.sp,
                          color: Colors.white,
                          ),
                          SizedBox(height: 1.h),
                          text_widget("400",
                          fontSize: 14.6.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          ),
                          SizedBox(height: 1.3.h),
                      
                      
                        ],
                      ),
                    ),
                  )),
                  SizedBox(width: 2.w),

                     Expanded(child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xffFAFAFA),
                      borderRadius: BorderRadius.circular(14)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal:10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 1.3.h),
                      
                          
                          Image.asset("assets/icons/sp3.png",height: 2.6.h,),
                          SizedBox(height: 1.h),
                          text_widget("Experience",
                          fontSize: 14.6.sp,
                          color: const Color(0xff23496B).withOpacity(0.50),
                          ),
                          SizedBox(height: 1.h),
                          text_widget("4. Years",
                          fontSize: 14.6.sp,
                          color: const Color(0xff23496B),
                          ),
                          SizedBox(height: 1.3.h),
                      
                      
                        ],
                      ),
                    ),
                  )),
                ],
              ),
              SizedBox(height: 3.h),
              Row(
                children: [
                  text_widget("Services",
                  fontWeight: FontWeight.w600,
                  )
                ],
              ),
                
                                        
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ...List.generate(3, (index){
                return                                  onPress(
                                          ontap: (){
                                            Get.to(const ServiceDetail());
                                          },
                                           child: Padding(
                                            padding: const EdgeInsets.all(
                                              8.0,
                                            ),
                                            child: 
                                        
                                            Container(
                                              width: 40.w,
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
                                                      height: 15.h,
                                                      width: Get.width,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  // Spacer(),
                                              
                                              
                                                  Padding(
                                                                                                 padding: const EdgeInsets.symmetric(horizontal:8.0,vertical: 5),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        // Spacer(),
                                                        text_widget(
                                                          "Irene foks",
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                     SizedBox(height: 0.5.h),
                                                        // Spacer(),
                                                        text_widget("Cleaner",
                                                        fontSize: 14.sp,
                                                        color: Colors.black54
                                                        ),
                                                        SizedBox(height: 0.5.h),

                                                        // Spacer(),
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
                                                            fontSize: 17.sp,
                                                            ),
                                                          ],
                                                        ),
                                                        SizedBox(height: 0.5.h),

                                                        // Spacer(),
                                                                                                    
                                                                                                    
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                                                                   ),
                                         
                                      
                              
                            );
        
              })
            ],
          ),
        ),
           SizedBox(height:3.h),
               Row(
                 children: [
                    text_widget("Reviews",
                    fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    onPress(
                      ontap: (){
                        Get.to(const MyReviewPage());
                      },
                      child: text_widget("See More ",
                      fontSize: 13.3.sp,
                      fontWeight: FontWeight.w400,
                      ),
                    )
                 ],
               ),
                SizedBox(height: 3.h),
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
               SizedBox(height: 23.h),
            ],
            ),
           )),
            ],
          ),
        ),
      ),
    );
  }
}