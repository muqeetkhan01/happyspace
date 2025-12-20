import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/auth/singup_page.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  double value = 3.5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/icons/shape.png"),
            SizedBox(height: 6.h),
            Center(
              child: Container(
                width: 87.w,
                decoration: BoxDecoration(
                  color: const Color(0xffFAFAFA),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    text_widget(
                      "Caregiver Review",
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 1.3.h),
                    const Divider(thickness: 0.7),
                    SizedBox(height: 2.3.h),
                    Center(
                      child: Image.asset("assets/icons/dpp.png", height: 9.h),
                    ),
                    SizedBox(height: 1.2.h),
                    Center(
                      child: text_widget(
                        "Amande Johnson",
                        fontWeight: FontWeight.w600,
                        // fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 1.3.h),
                    Center(
                      child: text_widget(
                        "Rate  the care provided Sunday, Jan 9",
                        fontSize: 13.6.sp,
                        color: const Color(0xff838E9D),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Row(
                      children: [
                        const Spacer(),
                        RatingStars(
                          axis: Axis.horizontal,
                          value: value,
                          onValueChanged: (v) {
                            //
                            setState(() {
                              value = v;
                            });
                          },
                          starCount: 5,
                          starSize: 30,

                          valueLabelRadius: 10,
                          maxValue: 5,
                          starSpacing: 5,
                          maxValueVisibility: false,
                          valueLabelVisibility: false,
                          animationDuration: const Duration(milliseconds: 1000),
                          // starBuilder: (index, color) {
                          //   return Icon(
                          //     Icons.star,
                          //     color: color,
                          //     size: 4.h,
                          //   );
                          // },
                          valueLabelPadding: const EdgeInsets.symmetric(
                            vertical: 1,
                            horizontal: 8,
                          ),
                          valueLabelMargin: const EdgeInsets.only(right: 8),
                          starOffColor: const Color(0xffe7e8ea),
                          starColor: const Color(0xffFFD040),
                          angle: 0,
                        ),
                        const Spacer(),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: text_widget(
                        "Review",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 0.8.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: textFieldWithPrefixSuffuxIconAndHintText(
                        "Additonal comments",
                        line: 6,
                        bColor: Colors.transparent,
                        radius: 12,
                        hintColor: const Color(0xff6B6B6B),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 17.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: gradientButton(
                              "Not Now",
                              font: 15,
                              txtColor: MyColors.primary,
                              ontap: () {},
                              width: 90,
                              height: 5.2,
                              radius: BorderRadius.circular(40),
                              isColor: false,
                              clr: MyColors.white,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: gradientButton(
                              "Submit",
                              font: 15,
                              txtColor: MyColors.white,
                              ontap: () {},
                              width: 90,
                              height: 5.2,
                              radius: BorderRadius.circular(40),
                              isColor: true,
                              clr: MyColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 3.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
