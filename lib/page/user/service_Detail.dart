import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/chat/chat_page.dart';
import 'package:happyspace/page/user/book_service.dart';
import 'package:happyspace/page/user/profile_view.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:readmore/readmore.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
class ServiceDetail extends StatefulWidget {
  const ServiceDetail({super.key});

  @override
  State<ServiceDetail> createState() => _ServiceDetailState();
}

class _ServiceDetailState extends State<ServiceDetail> {
   final PageController _controller = PageController();
  int _currentIndex = 0;
  final int totalPages = 3;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      int newIndex = _controller.page?.round() ?? 0;
      if (newIndex != _currentIndex) {
        setState(() {
          _currentIndex = newIndex;
        });
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton:   gradientButton("Set schedule",
                                            font: 16, txtColor: MyColors.white,
                                            ontap: () {
                                              Get.to(const BookService());
                                        
                                        },
                                            width: 90,
                                            height: 5.5,
                                            radius: BorderRadius.circular(40),
                                            isColor: true,
                                            clr: MyColors.primary),
      body: Stack(
        children: [
          SizedBox(
            height: 40.h,
            child: Stack(
              children: [
                PageView(
                  controller: _controller,
                  onPageChanged: (value) {
                    setState(() {
                      _currentIndex = value;
                    });
                  },
                  children: [
                    Image.asset("assets/images/simg.png",
                    fit: BoxFit.cover,
                    height: Get.height,
                    ),
                     Image.asset("assets/images/simg.png",
                    fit: BoxFit.cover,
                    height: Get.height,
                    ), Image.asset("assets/images/simg.png",
                    fit: BoxFit.cover,
                    height: Get.height,
                    )
                  ],
                ),
                Positioned.fill(
                  bottom: 5.4.h,
                  child: Align(
                  alignment: Alignment.bottomCenter,
                  child:    Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(totalPages, (index) {
            bool isActive = index == _currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 8),
              width: isActive ? 18 : 14,
              height: isActive ? 18 : 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isActive
                    ? const LinearGradient(
                        colors: [Colors.blue, Colors.purpleAccent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isActive ? null : Colors.blue.withOpacity(0.3),
              ),
            );
          }),
        ),
      
                )),
                Positioned.fill(child: Align(
                  alignment: Alignment.topLeft,
                  child:  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal:22.0),
                      child: DiamondMenuIcon(icon: Remix.arrow_left_s_line,clr: MyColors.primary,
                                clr1: MyColors.white,
                                ),
                    ),
                  ),
                ))
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 64.h,
              width: Get.width,
             decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              )
             ),
             child: SingleChildScrollView(
               child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal:22.0,vertical: 18),
                 child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        onPress(
                        
                             ontap: (){
                                      Get.to(const ProfileView());
                                    },
                          
                          child: Image.asset("assets/icons/dp.png",height: 5.6.h)),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  onPress(
                                    ontap: (){
                                      Get.to(const ProfileView());
                                    },
                                    child: text_widget("Irene foks",
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Spacer(),
                                  onPress(
                                    ontap: (){
                                      Get.to(const ChatScreenView(isBot: false));
                                    },
                                    child: Image.asset("assets/images/chat.png",height: 5.h))
                                ],
                              ),
                              // SizedBox(height: 1.5.h),
                              Row(
                                children: [
                                   Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 2.h,
                                                                  ),
                                                                  SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 2.h,
                                                                  ),
                                                                    SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 2.h,
                                                                  ),
                                                                  SizedBox(width: 0.3.w),
                                                                    Icon(Remix.star_fill,
                                                                  color: const Color(0xffFFD040),
                                                                  size: 2.h,
                                                                  ),
                                                                  SizedBox(width: 1.w),
                                                                  text_widget("5.0",
                                                                  fontSize: 15.6.sp,
                                                                  ),
                          
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        const Spacer(),
                        text_widget("\$18",
                        fontSize: 19.sp,
                        fontWeight: FontWeight.bold,
                        color: MyColors.primary,
                        ),
                        text_widget("/hr",
                         fontSize: 19.sp,
                        // fontWeight: FontWeight.w600,
                        color: MyColors.primary,
                        ),
                      ],
                    ),
                    SizedBox(height:3.h),
                    text_widget("Description",
                    fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height:1.h),
               
                         ReadMoreText(
                 "Irene is very competent in doing her job. he is the best worker who is very disciplined in  any case. She will do the job according to what you want Irene is very competent in doing her job. he is the best worker who is very disciplined in  any case. She will do the job according to what you want",
                 trimLines: 3,
                 style: GoogleFonts.plusJakartaSans(
                   color: Colors.black54,
                   fontWeight: FontWeight.w400
                 ),
                 colorClickableText: Colors.pink,
                 trimMode: TrimMode.Line,
                 trimCollapsedText: 'Show more',
                 trimExpandedText: 'Show less',
                 moreStyle: GoogleFonts.plusJakartaSans(fontSize: 14.sp, fontWeight: FontWeight.bold,color: MyColors.primary),
                 lessStyle: GoogleFonts.plusJakartaSans(fontSize: 14.sp, fontWeight: FontWeight.bold,color: MyColors.primary),
               
               ),
               SizedBox(height:3.h),
               Row(
                 children: [
                    text_widget("Reviews",
                    fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    text_widget("See More ",
                    fontSize: 13.3.sp,
                    fontWeight: FontWeight.w400,
                    )
                 ],
               ),
               SizedBox(height: 3.h),
               Row(
                 children: [
                   
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                         children: [
                           text_widget("4.4",
                           fontSize: 25.sp,
                           fontWeight: FontWeight.w600,
                           ),
                           SizedBox(width: 2.w),
                           Icon(Remix.star_fill,
                           color: const Color(0xffFFD040),
                           size: 3.5.h,
                           )
                         ],
                       ),
                       SizedBox(height: 1.4.h),
                       text_widget("923 Ratings\nand 257 Reviews",
                       color: const Color(0xff090F47).withOpacity(0.45),
                       fontSize: 14.4.sp,
                       ),
               
                     ],
                   ),
                   SizedBox(width: 4.w),
                   SizedBox(
                     height: 18.h,
                     child: const VerticalDivider(
                       
                     ),
                   ),
                   SizedBox(width: 4.w),
                   const Expanded(
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                     RatingProgressWidget(rating: 4, percentage: 67, fillColor: Colors.red),
                     SizedBox(height: 8),
                     RatingProgressWidget(rating: 4, percentage: 20, fillColor: Colors.red),
                     SizedBox(height: 8),
                     RatingProgressWidget(rating: 3, percentage: 7, fillColor: Colors.red),
                     SizedBox(height: 8),
                     RatingProgressWidget(rating: 2, percentage: 2, fillColor: Colors.red),
                     SizedBox(height: 8),
                     RatingProgressWidget(rating: 1, percentage: 0, fillColor: Colors.red),
                       ],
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
               ),
             ),
            ),
          ),
        ],
      ),
    );
  }

}


class RatingProgressWidget extends StatelessWidget {
  final int rating;
  final double percentage;
  final Color fillColor;

  const RatingProgressWidget({
    super.key,
    required this.rating,
    required this.percentage,
    required this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Rating number
        SizedBox(
          width: 20,
          child: Text(
            '$rating',
            style: const TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ),

        const SizedBox(width: 4),

        // Star icon
        const Icon(Icons.star, color: Colors.amber, size: 20),

        const SizedBox(width: 12),

        // Progress bar
        Expanded(
          child: Stack(
            children: [
              // Background bar
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              // Foreground bar (colored)
              FractionallySizedBox(
                widthFactor: percentage / 100,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 10),

        // Percentage text
        SizedBox(
          width: 40,
          child: Text(
            '${percentage.toInt()}%',
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
